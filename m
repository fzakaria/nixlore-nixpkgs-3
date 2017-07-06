From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS dataset with specified non-legacy mount point does not automount
Date: Thu, 06 Jul 2017 17:38:30 +0000
Message-ID: <27183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27183
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I expected to see all the mount points associated with all ZFS datasets to be mounted at boot. In this case that means that doing `ls /a` where zpool/a is non-empty would return files.

```
systemctl list-unit-files | grep zfs
zfs-mount.service                      enabled  
zfs-share.service                      enabled  
zfs-sync-zpool.service                 enabled  
zfs-zed.service                        enabled  
zfs-import.target                      linked   
zfs.target                             enabled  
```

```zfs list| grep zpool/a
zpool/a          1G  1T  1G  /a
```

`zfs-import.target` status according to systemd tools was `dead` and that's not supposed to happen.

This code is rather suspicious:
```
# Remove provided services as they are buggy
        rm $out/etc/systemd/system/zfs-import-*.service
``` 
@ https://github.com/NixOS/nixpkgs/blob/0518ec00b542c49a9bdb67eaee995d108cbe5846/pkgs/os-specific/linux/zfs/default.nix#L88

The zfs-import service is the service which seems to be related in all the reports surrounding this issue and seems a critical component, which cannot just be deleted. 

```
17.03.git.81fceb2 (Gorilla)
```

@Mic92 (since it appears you worked most recently on the code)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27183
