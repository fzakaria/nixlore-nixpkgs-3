From: "bts" <bts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: nofail option breaks remounting changed filesystems
Date: Sat, 04 Nov 2017 20:31:49 +0000
Message-ID: <31260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31260
X-GitHub-Login: bts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When a `fileSystems` entry is changed and the `"nofail"` option is specified, switching to the new configuration fails because `mount` doesn't recognize the `"nofail"` option (though `/etc/fstab` does.)

The `"nofail"` option should only be used to populate `/etc/fstab`, and not provided to `mount(8)` when remounting.

### Steps to reproduce

1. Add a `fileSystems` entry using `"nofail"` to `/etc/nixos/configuration.nix` like:
```nix
{
  fileSystems."/mnt/mac-home" =
    { fsType = "vboxsf";
      device = "mac-home";
      options = [ "ro" "uid=1001" "gid=100" "nofail" ];
    };
}
```
2. `sudo nixos-rebuild switch`

3. Change the `fileSystems` entry (e.g. remove the `uid=1001` entry above)

4. `sudo nixos-rebuild switch`

At this point we get an error like the following:
```
● mnt-mac\x2dhome.mount - /mnt/mac-home
   Loaded: loaded (/etc/fstab; generated; vendor preset: enabled)
   Active: active (mounted) (Result: exit-code) since Sat 2017-11-04 16:07:59 EDT; 1min 13s ago
    Where: /mnt/mac-home
     What: mac-home
     Docs: man:fstab(5)
           man:systemd-fstab-generator(8)
  Process: 5834 ExecRemount=/nix/store/baixlwb364lh3inyy4pcgdfacmg3amib-util-linux-2.30-bin/bin/mount mac-home /mnt/mac-home -o remount,ro,nofail -t vboxsf (code=exited, status=1/FAILURE)
    Tasks: 0 (limit: 4915)
   CGroup: /system.slice/mnt-mac\x2dhome.mount

Nov 04 16:07:59 vbox systemd[1]: Mounting /mnt/mac-home...
Nov 04 16:07:59 vbox systemd[1]: Mounted /mnt/mac-home.
Nov 04 16:08:43 vbox systemd[1]: Reloading /mnt/mac-home.
Nov 04 16:08:43 vbox systemd[1]: mnt-mac\x2dhome.mount: Mount process exited, code=exited status=1
Nov 04 16:08:43 vbox systemd[1]: Reload failed for /mnt/mac-home.
```
Running this command (`mount mac-home /mnt/mac-home -o remount,ro,nofail -t vboxsf`) by hand produces the following output:
```
unknown mount option `nofail'
valid options:
  rw         mount read write (default)
  ro         mount read only
  uid       =<arg> default file owner user id
  gid       =<arg> default file owner group id
  ttl       =<arg> time to live for dentry
  iocharset =<arg> i/o charset (default utf8)
  convertcp =<arg> convert share name from given charset to utf8
  dmode     =<arg> mode of all directories
  fmode     =<arg> mode of all regular files
  umask     =<arg> umask of directories and regular files
  dmask     =<arg> umask of directories
  fmask     =<arg> umask of regular files
```
I am able to successfully switch to the new configuration if I first manually unmount the partition (`umount /mnt/mac-home`).

## Technical details

* System: NixOS 17.09.1756.c99239bca0 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1756.c99239bca0
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31260
