From: "tensorfields" <tensorfields@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install: "error: the group `nixbld' specified in `build-users-group' does not exist"
Date: Sun, 28 Dec 2014 22:49:36 +0000
Message-ID: <5494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5494
X-GitHub-Login: tensorfields
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to install a NixOS 14.12.219 with a stock configuration, `gummiboot-builder.py` fails during the `nixos-install` process:
```
[root@nixos:~]# nixos-install
building the system configuration...
copying NixOS/Nixpkgs sources...
finalising the installation...
Copied /nix/store/szix6xpdmvabf0fs57162issprrbj2c3-gummiboot-45/lib/gummiboot/gummibootx64.efi to /boot/EFI/gummiboot/gummibootx64.efi.
Copied /nix/store/szix6xpdmvabf0fs57162issprrbj2c3-gummiboot-45/lib/gummiboot/gummibootx64.efi to /boot/EFI/Boot/BOOTX64.EFI.
Created EFI boot entry "Linux Boot Manager".
error: the group ‘nixbld’ specified in ‘build-users-group’ does not exist
Traceback (most recent call last):
  File "/nix/store/m94d69c16xswpfbnxd8422z323cd1hkq-gummiboot-builder.py", line 111, in <module>
    gens = get_generations("system")
  File "/nix/store/m94d69c16xswpfbnxd8422z323cd1hkq-gummiboot-builder.py", line 66, in get_generations
    "/nix/var/nix/profiles/%s" % (profile)
  File "/nix/store/rhghn8brqrz4j5ndkhwnm4afqjvk7zi8-python-2.7.9/lib/python2.7/subprocess.py", line 573, in check_output
    raise CalledProcessError(retcode, cmd, output=output)
subprocess.CalledProcessError: Command '['/nix/store/2v5ck8fgz2m38l9fg6m9d4x0afsydfk6-nix-1.8/bin/nix-env', '--list-generations', '-p', '/nix/var/nix/profiles/system']' returned non-zero exit status 1
```
Running the failing commands manually returns a zero exit status,
```
[root@nixos:~]# /mnt/nix/store/2v5ck8fgz2m38l9fg6m9d4x0afsydfk6-nix-1.8/bin/nix-env --list-generations -p /mnt/nix/var/nix/profiles/system
   1   2014-12-28 06:19:02   
   2   2014-12-28 06:23:26   
   3   2014-12-28 06:33:20   
   4   2014-12-28 06:38:02   
   5   2014-12-28 06:40:53   
   6   2014-12-28 06:46:02   
   7   2014-12-28 06:50:25   
   8   2014-12-28 06:52:05   
   9   2014-12-28 06:52:46   
  10   2014-12-28 06:58:40   
  11   2014-12-28 06:59:18   
  12   2014-12-28 06:59:38   
  13   2014-12-28 07:02:06   
  14   2014-12-28 07:17:10   
  15   2014-12-28 23:24:42   
  16   2014-12-28 23:25:26   (current)
```
```
[root@nixos:~]# /mnt/nix/store/m94d69c16xswpfbnxd8422z323cd1hkq-gummiboot-builder.py /mnt/etc/nixos/configuration.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5494
