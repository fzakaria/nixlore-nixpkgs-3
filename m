From: "mwasilew2" <mwasilew2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: running updatedb on the cli tries to write to /nix/store which is a read-only file system
Date: Thu, 23 Mar 2017 20:50:55 +0000
Message-ID: <24250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24250
X-GitHub-Login: mwasilew2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

updatedb tries to write to /nix/store which is a read-only file system:
`/nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/var/locatedb.n: Read-only file system`

this path comes from updatedb shell script: `/nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/bin/updatedb`
which was modified in nix (this line is different in the gnu sources):
186: ${LOCATE_DB=/nix/store/95vfigaqdg8jg5bk961k1x06j86p5fh0-findutils-4.6.0/var/locatedb}


### Steps to reproduce

run as root or normal user in a login shell: `updatedb`


## Technical details

* System: VERSION="16.09.1836.067e66a (Flounder)"
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: "16.09.1836.067e66a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24250
