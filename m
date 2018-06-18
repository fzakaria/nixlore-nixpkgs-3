From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS GCE: hanging dev-mapper-foo.device for luks encrypted volumes
Date: Mon, 18 Jun 2018 15:22:06 +0000
Message-ID: <42165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42165
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Image**: NixOS 18.03
**Kernel**:
```
[root@localhost:~]# uname -a
Linux machine 4.14.44 #1-NixOS SMP Fri May 25 14:18:02 UTC 2018 x86_64 GNU/Linux
```

Observations:
===========
NixOps expression relevant parts:
```
deployment.targetEnv = "gce";
deployment.gce = { 
   inherit region network subnet tags;
   instanceType = lib.mkDefault instanceType;
   project = project;
   serviceAccount = serviceAccount;
   accessKey = builtins.readFile accessKey;
   rootDiskSize = 100;
};
fileSystems."/data" = { 
   fsType = "xfs";
   options = [ "x-systemd.device-timeout=100min" "noatime" "nodiratime" ];
   autoFormat = true;
   gce.disk = null;
   gce.disk_name = null;
   gce.size = 500;
   gce.diskType = "ssd";
   gce.encrypt = true;
};
```

* Deploying the above expression leads to a dev-mapper-name.device timing out
 _note that I add **x-systemd.device-timeout=100min** just to make the unit wait more while I'm looking at stuff but it's not really relevant_:
```
[root@localhost:~]# systemctl list-jobs
 JOB UNIT                                                                             TYPE  STATE  
1098 nscd.service                                                                     start waiting
 681 google-shutdown-scripts.service                                                  start waiting
 861 network-interfaces.target                                                        start waiting
1140 sockets.target                                                                   start waiting
 936 network-local-commands.service                                                   start waiting
 837 google-startup-scripts.service                                                   start waiting
 862 network-link-eth0.service                                                        start waiting
1207 systemd-update-done.service                                                      start waiting
1203 systemd-journal-catalog-update.service                                           start waiting
1229 systemd-tmpfiles-clean.timer                                                     start waiting
 765 multi-user.target                                                                start waiting
 455 mkfs-dev-mapper-n\x2de4f2f7331b0b11e8af4202420fd689de\x2dmachine\x2ddata.service start waiting
 446 dev-mapper-n\x2de4f2f7331b0b11e8af4202420fd689de\x2dmachine\x2ddata.device       start running
 444 local-fs.target                                                                  start waiting
 853 google-network-setup.service                                                     start waiting
1064 nix-daemon.socket                                                                start waiting
1178 sysinit.target                                                                   start waiting
 445 data.mount                                                                       start waiting
1285 timers.target                                                                    start waiting

19 jobs listed.
```
* While the dev-mapper-name.device is running indefinitely, I noticed that the device is actually there:
```
[root@localhost:~]# ll /dev/mapper/n-e4f2f7331b0b11e8af4202420fd689de-machine-data 
brw------- 1 root root 254, 0 Jun 18 14:45 /dev/mapper/n-e4f2f7331b0b11e8af4202420fd689de-machine-data
``` 
So the issue seems to be some uevent not coming up, to notify systemd to continue mounting the device. 

* Changing the volume size to 10Gb for example makes the issue disappear, and `udevadm monitor -e` shows the difference in the uevents being sent where one stops at:
```
UDEV  [189.818231] add      /devices/virtual/block/dm-0 (block)
ACTION=add
DEVNAME=/dev/dm-0
DEVPATH=/devices/virtual/block/dm-0
DEVTYPE=disk
DM_UDEV_DISABLE_DISK_RULES_FLAG=1
DM_UDEV_DISABLE_OTHER_RULES_FLAG=1
DM_UDEV_DISABLE_SUBSYSTEM_RULES_FLAG=1
MAJOR=254
MINOR=0
PATH=/nix/store/i0li3pr733rs0bxhm4vrvy5wpbnkm2q6-udev-path/bin:/nix/store/i0li3pr733rs0bxhm4vrvy5wpbnkm2q6-udev-path/sbin
SEQNUM=2831
SUBSYSTEM=block
SYNTH_UUID=0
SYSTEMD_READY=0
TAGS=:systemd:
USEC_INITIALIZED=189818094
```
And the other working (with 10Gb) continues to:
```
UDEV  [221.586363] add      /devices/virtual/block/dm-0 (block)
ACTION=add
DEVNAME=/dev/dm-0
DEVPATH=/devices/virtual/block/dm-0
DEVTYPE=disk
DM_UDEV_DISABLE_DISK_RULES_FLAG=1
DM_UDEV_DISABLE_OTHER_RULES_FLAG=1
DM_UDEV_DISABLE_SUBSYSTEM_RULES_FLAG=1
MAJOR=254
MINOR=0
PATH=/nix/store/i0li3pr733rs0bxhm4vrvy5wpbnkm2q6-udev-path/bin:/nix/store/i0li3pr733rs0bxhm4vrvy5wpbnkm2q6-udev-path/sbin
SEQNUM=2844
SUBSYSTEM=block
SYSTEMD_READY=0
TAGS=:systemd:
USEC_INITIALIZED=221586194

KERNEL[221.625883] add      /module/dm_crypt (module)
ACTION=add
DEVPATH=/module/dm_crypt
SEQNUM=2845
SUBSYSTEM=module

KERNEL[221.626738] change   /devices/virtual/block/dm-0 (block)
ACTION=change
DEVNAME=/dev/dm-0
DEVPATH=/devices/virtual/block/dm-0
DEVTYPE=disk
DM_COOKIE=4231180
MAJOR=254
MINOR=0
SEQNUM=2846
SUBSYSTEM=block

UDEV  [221.627076] add      /module/dm_crypt (module)
ACTION=add
DEVPATH=/module/dm_crypt
PATH=/nix/store/i0li3pr733rs0bxhm4vrvy5wpbnkm2q6-udev-path/bin:/nix/store/i0li3pr733rs0bxhm4vrvy5wpbnkm2q6-udev-path/sbin
SEQNUM=2845
SUBSYSTEM=module
USEC_INITIALIZED=221626925

UDEV  [221.638694] change   /devices/virtual/block/dm-0 (block)
ACTION=change
DEVLINKS=/dev/mapper/n-e4f2f7331b0b11e8af4202420fd689de-machine-data /dev/disk/by-id/dm-uuid-CRYPT-LUKS1-a7281f2d2c5a47ea9c0ecc690dce77fc-n-e4f2f7331b0b11e8af4202420fd689de-machine-data /dev/disk/by-id/dm-name-n-e4f2f7331b0b11e8af4202420fd689de-machine-data
DEVNAME=/dev/dm-0
DEVPATH=/devices/virtual/block/dm-0
DEVTYPE=disk
DM_ACTIVATION=1
DM_COOKIE=4231180
DM_NAME=n-e4f2f7331b0b11e8af4202420fd689de-machine-data
DM_SUSPENDED=0
DM_UDEV_PRIMARY_SOURCE_FLAG=1
DM_UDEV_RULES_VSN=2
DM_UUID=CRYPT-LUKS1-a7281f2d2c5a47ea9c0ecc690dce77fc-n-e4f2f7331b0b11e8af4202420fd689de-machine-data
MAJOR=254
MINOR=0
PATH=/nix/store/i0li3pr733rs0bxhm4vrvy5wpbnkm2q6-udev-path/bin:/nix/store/i0li3pr733rs0bxhm4vrvy5wpbnkm2q6-udev-path/sbin
SEQNUM=2846
SUBSYSTEM=block
TAGS=:systemd:
USEC_INITIALIZED=221586194

KERNEL[221.846544] change   /devices/virtual/block/dm-0 (block)
ACTION=change
DEVNAME=/dev/dm-0
DEVPATH=/devices/virtual/block/dm-0
DEVTYPE=disk
MAJOR=254
MINOR=0
SEQNUM=2847
SUBSYSTEM=block
SYNTH_UUID=0

UDEV  [221.859197] change   /devices/virtual/block/dm-0 (block)
ACTION=change
DEVLINKS=/dev/disk/by-uuid/42fc42ce-43f3-4ea9-9823-c596f6ad3166 /dev/mapper/n-e4f2f7331b0b11e8af4202420fd689de-machine-data /dev/disk/by-id/dm-uuid-CRYPT-LUKS1-a7281f2d2c5a47ea9c0ecc690dce77fc-n-e4f2f7331b0b11e8af4202420fd689de-machine-data /dev/disk/by-id/dm-name-n-e4f2f7331b0b11e8af4202420fd689de-machine-data
DEVNAME=/dev/dm-0
DEVPATH=/devices/virtual/block/dm-0
DEVTYPE=disk
DM_NAME=n-e4f2f7331b0b11e8af4202420fd689de-machine-data
DM_SUSPENDED=0
DM_UDEV_PRIMARY_SOURCE_FLAG=1
DM_UDEV_RULES_VSN=2
DM_UUID=CRYPT-LUKS1-a7281f2d2c5a47ea9c0ecc690dce77fc-n-e4f2f7331b0b11e8af4202420fd689de-machine-data
ID_FS_TYPE=xfs
ID_FS_USAGE=filesystem
ID_FS_UUID=42fc42ce-43f3-4ea9-9823-c596f6ad3166
ID_FS_UUID_ENC=42fc42ce-43f3-4ea9-9823-c596f6ad3166
MAJOR=254
MINOR=0
PATH=/nix/store/i0li3pr733rs0bxhm4vrvy5wpbnkm2q6-udev-path/bin:/nix/store/i0li3pr733rs0bxhm4vrvy5wpbnkm2q6-udev-path/sbin
SEQNUM=2847
SUBSYSTEM=block
SYNTH_UUID=0
TAGS=:systemd:
USEC_INITIALIZED=221586194
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42165
