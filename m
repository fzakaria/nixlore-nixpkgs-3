From: "mwasilew2" <mwasilew2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update-locatedb service is not processing /nix/store
Date: Thu, 23 Mar 2017 20:42:44 +0000
Message-ID: <24249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24249
X-GitHub-Login: mwasilew2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
systemd service for updating locatedb is not processing files in /nix/store

There are no error messages for /nix/store:
```
Mar 23 19:48:43 nixos systemd[1]: Started Update Locate Database.
Mar 23 19:48:43 nixos su[4263]: Successful su for nobody by root
Mar 23 19:48:43 nixos su[4263]: pam_unix(su:session): session opened for user nobody by (uid=0)
Mar 23 19:48:43 nixos su[4265]: Successful su for nobody by root
Mar 23 19:48:43 nixos su[4265]: pam_unix(su:session): session opened for user nobody by (uid=0)
Mar 23 19:48:43 nixos su[4267]: Successful su for nobody by root
Mar 23 19:48:43 nixos su[4267]: pam_unix(su:session): session opened for user nobody by (uid=0)
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/var/spool/exim/input’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/var/spool/exim/msglog’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/var/spool/exim/db’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/var/db/sudo’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/var/lib/NetworkManager’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/lost+found’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/root’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/boot’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/run/sudo’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/run/user/1000’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/run/systemd/ask-password-block’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/run/systemd/inaccessible’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/run/nix/remote-stores’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/run/keys’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/etc/NetworkManager/system-connections’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/home/guest’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/home/michal’: Permission denied
Mar 23 19:48:43 nixos update-locatedb-start[4229]: /nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/find: ‘/home/lost+found’: Permission denied
```


### Steps to reproduce
1. install any package: `nix-env -i wgetpaste`
2. trigger db update: `systemctl start update-locatedb`
3. `locate wgetpaste`

works fine when run from cli:
1. `updatedb --output=locatedb.file`
2. `locate --database=locatedb.file firejail`
3. `nix-env -i firejail`
4. `updatedb --output=locatedb.file`
5. `locate --database=locatedb.file firejail`


## Technical details

* System: VERSION="16.09.1836.067e66a (Flounder)"
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: "16.09.1836.067e66a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24249
