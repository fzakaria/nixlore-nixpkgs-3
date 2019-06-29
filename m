From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS Catalina 10.15 Beta
Date: Sat, 29 Jun 2019 10:43:09 +0000
Message-ID: <63918.c506947589@nixpkgs.nixlore.dev>
In-Reply-To: <63918@nixpkgs.nixlore.dev>
References: <63918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63918#issuecomment-506947589
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New disk layout:
```
/dev/disk0 (internal, physical):
   #:                       TYPE NAME                    SIZE       IDENTIFIER
   0:      GUID_partition_scheme                        *251.0 GB   disk0
   1:                        EFI EFI                     314.6 MB   disk0s1
   2:                 Apple_APFS Container disk1         250.0 GB   disk0s2

/dev/disk1 (synthesized):
   #:                       TYPE NAME                    SIZE       IDENTIFIER
   0:      APFS Container Scheme -                      +250.0 GB   disk1
                                 Physical Store disk0s2
   1:                APFS Volume Macintosh HD - Data     221.4 GB   disk1s1
   2:                APFS Volume Preboot                 22.9 MB    disk1s2
   3:                APFS Volume Recovery                527.0 MB   disk1s3
   4:                APFS Volume VM                      1.1 GB     disk1s4
   5:                APFS Volume Macintosh HD            10.6 GB    disk1s5
```
```
› mount
/dev/disk1s5 on / (apfs, local, read-only, journaled)
devfs on /dev (devfs, local, nobrowse)
/dev/disk1s1 on /System/Volumes/Data (apfs, local, journaled, nobrowse)
/dev/disk1s4 on /private/var/vm (apfs, local, journaled, nobrowse)
map -hosts on /net (autofs, nosuid, automounted, nobrowse)
map auto_home on /home (autofs, automounted, nobrowse)
```
There is some sort of overlayfs going on, i. e. the data in the actual root partition and in the data partition is merged. But I am not sure how exactly it works. Some directories seem to be “bind-mounted”, some are merged, but only somehow selectively (?).
```
› ls /usr/share
<...>                        snmp                        <...>
› ls /System/Volumes/Data/usr/share
snmp
› sudo touch /System/Volumes/Data/usr/share/hi
› ls /usr/share/hi
ls: /usr/share/hi: No such file or directory
› sudo rm /System/Volumes/Data/usr/share/hi
```
```
› ls /System/Volumes/Data/usr/local
Caskroom      Cellar        Frameworks    Homebrew      bin           etc           include       lib           lmm           opt           remotedesktop sbin          share         var
› sudo touch /usr/local/hi
› ls /System/Volumes/Data/usr/local/hi
/System/Volumes/Data/usr/local/hi
› sudo rm /System/Volumes/Data/usr/local/hi
```
