From: "rdesfo" <rdesfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker doesn't use apparmor when enabled
Date: Sat, 18 Feb 2017 19:29:57 +0000
Message-ID: <22953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22953
X-GitHub-Login: rdesfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running docker container the [default apparmor profile](http://docs.master.dockerproject.org/engine/security/apparmor/#understand-the-policies)  is not used.  Would  it be possible to add something like [transmission uses](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/nixos/modules/services/torrent/transmission.nix#L107)  for docker?

rough draft (needs to be fixed):
```
    # AppArmor profile
    security.apparmor.profiles = mkIf apparmor [
      (pkgs.writeText "apparmor-docker-daemon" ''
        #include <tunables/global>
        ${pkgs.transmission}/bin/docker-daemon {

            profile docker-default flags=(attach_disconnected,mediate_deleted) {

                #include <abstractions/base>

               network,
               capability,
               file,
               umount,

              deny @{PROC}/{*,**^[0-9*],sys/kernel/shm*} wkx,
              deny @{PROC}/sysrq-trigger rwklx,
              deny @{PROC}/mem rwklx,
              deny @{PROC}/kmem rwklx,
              deny @{PROC}/kcore rwklx,

              deny mount,

              deny /sys/[^f]*/** wklx,
              deny /sys/f[^s]*/** wklx,
              deny /sys/fs/[^c]*/** wklx,
              deny /sys/fs/c[^g]*/** wklx,
              deny /sys/fs/cg[^r]*/** wklx,
              deny /sys/firmware/efi/efivars/** rwklx,
              deny /sys/kernel/security/** rwklx,
         }
    };
}
```
### Steps to reproduce

start container
``` bash
docker run -it alpine sh
```
check apparmor
``` bash
$ sudo aa-status 
[sudo] password for ryan: 
apparmor module is loaded.
1 profiles are loaded.
1 profiles are in enforce mode.
   /var/setuid-wrappers/ping
0 profiles are in complain mode.
0 processes have profiles defined.
0 processes are in enforce mode.
0 processes are in complain mode.
0 processes are unconfined but have a profile defined.
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
``` bash
$ nixos-version 
16.09.1722.47fbc9c (Flounder)
$ docker version
Client:
 Version:      1.12.6
 API version:  1.24
 Go version:   go1.7.4
 Git commit:   23cf638
 Built:        Thu Jan 26 19:12:35 2017
 OS/Arch:      linux/amd64

Server:
 Version:      1.12.6
 API version:  1.24
 Go version:   go1.7.4
 Git commit:   23cf638
 Built:        Thu Jan 26 19:12:35 2017
 OS/Arch:      linux/amd64
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22953
