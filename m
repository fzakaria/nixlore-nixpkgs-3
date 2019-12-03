From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpe-ltfs: init at 3.4.2_Z7550-02501
Date: Tue, 03 Dec 2019 21:12:15 +0000
Message-ID: <74814.c561358900@nixpkgs.nixlore.dev>
In-Reply-To: <74814@nixpkgs.nixlore.dev>
References: <74814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74814#issuecomment-561358900
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... because I must ...
```
[nix-shell:~]# mkltfs -d /dev/st0 -s LTFS01 -n RED001L6-ltfs
LTFS15000I Starting mkltfs, HPE StoreOpen Software version 3.4.2, log level 2
LTFS15041I Launched by "mkltfs -d /dev/st0 -s LTFS01 -n RED001L6-ltfs"
LTFS15042I This binary is built for Linux (x86_64)
LTFS15043I GCC version is 8.3.0
LTFS17087I Kernel version: Linux version 4.19.87 (nixbld@localhost) (gcc version 8.3.0 (GCC)) #1-NixOS SMP Sun Dec 1 08:17:47 UTC 2019 i386
LTFS17089I Distribution: NAME=NixOS
LTFS15003I Formatting device '/dev/st0'
LTFS15004I LTFS volume blocksize: 524288
LTFS15005I Index partition placement policy: None

LTFS17085I Plugin: Loading "ltotape" driver
LTFS20013I Drive type is HP LTO6, serial number is HUJ5394MU0
LTFS17160I Maximum device block size is 524288
LTFS17157I Changing the drive setting to write-anywhere mode
LTFS17302W Cannot retrieve attribute (volumelockstate=0x1623)
LTFS17302W Cannot retrieve attribute (Application Vendor=0x800)
LTFS15049I Checking the medium (mount)
LTFS15010I Creating data partition b on SCSI partition 1
LTFS15011I Creating index partition a on SCSI partition 0
LTFS17165I Resetting the medium's capacity proportion
LTFS11097I Partitioning the medium
LTFS20107I Replacing existing MAM barcode RED001L6                         with user-specified LTFS01
LTFS11100I Writing label to partition b
LTFS11278I Writing index to partition b
LTFS11100I Writing label to partition a
LTFS11278I Writing index to partition a
LTFS15013I Volume UUID is: 94075569-23e4-4637-b432-9d33439bd3ec

LTFS15019I Volume capacity is 2350 GB
LTFS20076I Triggering drive diagnostic dump
LTFS20096I Diagnostic dump complete
LTFS15024I Medium formatted successfully

[nix-shell:~]# ltfs /ltfs
6bdf LTFS14000I LTFS starting, HPE StoreOpen Software version 3.4.2, log level 2
6bdf LTFS14058I LTFS Format Specification version 2.4.0
6bdf LTFS14104I Launched by "ltfs /ltfs"
6bdf LTFS14105I This binary is built for Linux (x86_64)
6bdf LTFS14106I GCC version is 8.3.0
6bdf LTFS17087I Kernel version: Linux version 4.19.87 (nixbld@localhost) (gcc version 8.3.0 (GCC)) #1-NixOS SMP Sun Dec 1 08:17:47 UTC 2019 i386
6bdf LTFS17089I Distribution: NAME=NixOS
6bdf LTFS14063I Sync type is "time", Sync time is 300 sec
6bdf LTFS17085I Plugin: Loading "ltotape" driver
6bdf LTFS17085I Plugin: Loading "unified" iosched
6bdf LTFS20013I Drive type is HP LTO6, serial number is HUJ5394MU0
6bdf LTFS17160I Maximum device block size is 524288
6bdf LTFS17157I Changing the drive setting to write-anywhere mode
6bdf LTFS11005I Mounting the volume
6bdf LTFS14111I Initial setup completed successfully
6bdf LTFS14112I Invoke 'mount' command to check the result of final setup
6bdf LTFS14113I Specified mount point is listed if succeeded

[nix-shell:~]# df -h /ltfs
Filesystem      Size  Used Avail Use% Mounted on
ltfs:/dev/nst0  2.3T     0  2.3T   0% /ltfs
```
