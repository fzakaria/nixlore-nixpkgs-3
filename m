From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: 0.27 -> 0.29
Date: Sun, 09 Oct 2016 23:09:32 +0000
Message-ID: <17015.c252519790@nixpkgs.nixlore.dev>
In-Reply-To: <17015@nixpkgs.nixlore.dev>
References: <17015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17015#issuecomment-252519790
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, my attempts were not successful:

```
[root@ip-172-30-0-51:~/nixpkgs]# ./result//bin/growpart /dev/xvda 1
attempt to resize /dev/xvda failed. /nix/store/1sf1hnv3kw5jrjp0v8i9bdzrfw8rqbnl-util-linux-2.28.1-bin/bin/sfdisk output below:
| Backup files:
|          MBR (offset     0, size   512): /tmp/growpart.TqYf6I/backup-xvda-0x00000000.bak
| 
| Disk /dev/xvda: 7 GiB, 7516192768 bytes, 14680064 sectors
| Units: sectors of 1 * 512 = 512 bytes
| Sector size (logical/physical): 512 bytes / 512 bytes
| I/O size (minimum/optimal): 512 bytes / 512 bytes
| Disklabel type: dos
| Disk identifier: 0x1d80d496
| 
| Old situation:
| 
| Device     Boot Start     End Sectors Size Id Type
| /dev/xvda1       2048 4194303 4192256   2G 83 Linux
| 
| >>> Script header accepted.
| >>> Script header accepted.
| >>> Script header accepted.
| >>> Script header accepted.
| >>> Created a new DOS disklabel with disk identifier 0x1d80d496.
| Created a new partition 1 of type 'Linux' and of size 7 GiB.
| /dev/xvda2: 
| New situation:
| 
| Device     Boot Start      End  Sectors Size Id Type
| /dev/xvda1       2048 14680063 14678016   7G 83 Linux
| 
| The partition table has been altered.
| Calling ioctl() to re-read partition table.
| Re-reading the partition table failed.: Device or resource busy
| The kernel still uses the old table. The new table will be used at the next reboot or after you run partprobe(8) or kpartx(8).
FAILED: failed to resize
***** WARNING: Resize failed, attempting to revert ******
512+0 records in
512+0 records out
512 bytes copied, 0.000410368 s, 1.2 MB/s
***** Appears to have gone OK ****

[root@ip-172-30-0-51:~/nixpkgs]# mount
devtmpfs on /dev type devtmpfs (rw,nosuid,size=51044k,nr_inodes=126446,mode=755)
devpts on /dev/pts type devpts (rw,nosuid,noexec,relatime,gid=3,mode=620,ptmxmode=000)
tmpfs on /dev/shm type tmpfs (rw,nosuid,nodev)
proc on /proc type proc (rw,nosuid,nodev,noexec,relatime)
tmpfs on /run type tmpfs (rw,nodev,size=255216k,mode=755)
ramfs on /run/keys type ramfs (rw,nosuid,nodev,relatime,mode=750,gid=96)
sysfs on /sys type sysfs (rw,nosuid,nodev,noexec,relatime)
/dev/xvda1 on / type ext4 (rw,relatime,data=ordered)
/dev/xvda1 on /nix/store type ext4 (ro,relatime,data=ordered)
securityfs on /sys/kernel/security type securityfs (rw,nosuid,nodev,noexec,relatime)
tmpfs on /sys/fs/cgroup type tmpfs (ro,nosuid,nodev,noexec,mode=755)
cgroup on /sys/fs/cgroup/systemd type cgroup (rw,nosuid,nodev,noexec,relatime,xattr,release_agent=/run/current-system/systemd/lib/systemd/systemd-cgroups-agent,name=systemd)
cgroup on /sys/fs/cgroup/pids type cgroup (rw,nosuid,nodev,noexec,relatime,pids)
cgroup on /sys/fs/cgroup/cpuset type cgroup (rw,nosuid,nodev,noexec,relatime,cpuset)
cgroup on /sys/fs/cgroup/net_cls type cgroup (rw,nosuid,nodev,noexec,relatime,net_cls)
cgroup on /sys/fs/cgroup/cpu,cpuacct type cgroup (rw,nosuid,nodev,noexec,relatime,cpu,cpuacct)
cgroup on /sys/fs/cgroup/blkio type cgroup (rw,nosuid,nodev,noexec,relatime,blkio)
cgroup on /sys/fs/cgroup/freezer type cgroup (rw,nosuid,nodev,noexec,relatime,freezer)
cgroup on /sys/fs/cgroup/memory type cgroup (rw,nosuid,nodev,noexec,relatime,memory)
cgroup on /sys/fs/cgroup/devices type cgroup (rw,nosuid,nodev,noexec,relatime,devices)
systemd-1 on /proc/sys/fs/binfmt_misc type autofs (rw,relatime,fd=28,pgrp=1,timeout=0,minproto=5,maxproto=5,direct)
hugetlbfs on /dev/hugepages type hugetlbfs (rw,relatime)
debugfs on /sys/kernel/debug type debugfs (rw,relatime)
mqueue on /dev/mqueue type mqueue (rw,relatime)
fusectl on /sys/fs/fuse/connections type fusectl (rw,relatime)
tmpfs on /run/user/0 type tmpfs (rw,nosuid,nodev,relatime,size=102084k,mode=700)
binfmt_misc on /proc/sys/fs/binfmt_misc type binfmt_misc (rw,relatime)

[root@ip-172-30-0-51:~/nixpkgs]# df -ha
Filesystem                Size  Used Avail Use% Mounted on
devtmpfs                   50M     0   50M   0% /dev
devpts                       0     0     0    - /dev/pts
tmpfs                     499M     0  499M   0% /dev/shm
proc                         0     0     0    - /proc
tmpfs                     250M  4.3M  246M   2% /run
ramfs                        0     0     0    - /run/keys
sysfs                        0     0     0    - /sys
/dev/disk/by-label/nixos  2.0G  1.7G  196M  90% /
/dev/disk/by-label/nixos  2.0G  1.7G  196M  90% /nix/store
securityfs                   0     0     0    - /sys/kernel/security
tmpfs                     499M     0  499M   0% /sys/fs/cgroup
cgroup                       0     0     0    - /sys/fs/cgroup/systemd
cgroup                       0     0     0    - /sys/fs/cgroup/pids
cgroup                       0     0     0    - /sys/fs/cgroup/cpuset
cgroup                       0     0     0    - /sys/fs/cgroup/net_cls
cgroup                       0     0     0    - /sys/fs/cgroup/cpu,cpuacct
cgroup                       0     0     0    - /sys/fs/cgroup/blkio
cgroup                       0     0     0    - /sys/fs/cgroup/freezer
cgroup                       0     0     0    - /sys/fs/cgroup/memory
cgroup                       0     0     0    - /sys/fs/cgroup/devices
systemd-1                    -     -     -    - /proc/sys/fs/binfmt_misc
hugetlbfs                    0     0     0    - /dev/hugepages
debugfs                      0     0     0    - /sys/kernel/debug
mqueue                       0     0     0    - /dev/mqueue
fusectl                      0     0     0    - /sys/fs/fuse/connections
tmpfs                     100M  8.0K  100M   1% /run/user/0
binfmt_misc                  0     0     0    - /proc/sys/fs/binfmt_misc

[root@ip-172-30-0-51:~/nixpkgs]# ./result//bin/growpart /dev/xvda 1 --help
growpart disk partition
   rewrite partition table so that partition takes up all the space it can
   options:
    -h | --help       print Usage and exit
         --fudge F    if part could be resized, but change would be
                      less than 'F', do not resize (default: 20480)
    -N | --dry-run    only report what would be done, show new '/nix/store/1sf1hnv3kw5jrjp0v8i9bdzrfw8rqbnl-util-linux-2.28.1-bin/bin/sfdisk -d'
    -v | --verbose    increase verbosity / debug
    -u | --update  R  update the the kernel partition table info after growing
                      this requires kernel support and 'partx --update'
                      R is one of:
                       - 'auto'  : [default] update partition if possible
                       - 'force' : try despite sanity checks (fail on failure)
                       - 'off'   : do not attempt
                       - 'on'    : fail if sanity checks indicate no support

   Example:
    - growpart /dev/sda 1
      Resize partition 1 on /dev/sda

```

Happy to try again if you can help me out.
