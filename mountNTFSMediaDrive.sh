if [[ -z $1 ]]; then
    read -p "Please input a location to search for a media disk to mount [/dev/sda1]: " diskSearch
    if [[ -z $diskSearch ]]; then
        diskSearch="/dev/sda1"
    fi
else
    diskSearch=$1
fi

echo "Searching for a disk at: $diskSearch"
foundDisk=$(sudo fdisk -l | grep $diskSearch -i)
if [[ -z $foundDisk ]]; then
    echo "Disk not found. Please plug in the media drive and try again"
    exit 1
fi
echo "Found a disk at: $diskSearch"

if [[ -z $2 ]]; then
    read -p "Would you like to mount the disk to /run/media/$USER? [y/n]: " mountResponse
    case "$mountResponse" in
        "" | "y" | "Y")
            mountSearch="/run/media/$USER" ;;

        "n" | "N")
            read -p "Please input a location to mount the media disk [/run/media]: " mountSearch
            if [[ -z $mountSearch ]]; then
                mountSearch="/run/media"
            fi ;;
        *)
            mountSearch="/run/media";;
    esac
fi

echo "Mounting disk at $mountSearch"
sudo mkdir $mountSearch
sudo ntfs-3g $diskSearch $mountSearch

echo "Disk mounted! Enjoy your media :3"