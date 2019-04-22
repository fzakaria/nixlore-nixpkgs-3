From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma5 test job broken in nixos-unstable
Date: Mon, 22 Apr 2019 19:35:38 +0000
Message-ID: <60036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60036
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`kio-extras` fails to build: https://hydra.nixos.org/job/nixpkgs/trunk/kdeApplications.kio-extras.x86_64-linux

This breaks https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents

First broken: https://hydra.nixos.org/build/92448979

Looks like an issue with the `libssh` update (25ebfe22e901017fe863a0a8ea824c790dbce125):
```
CMake Error at /nix/store/06gmnf6lb9dz2jm7kjmk65plw5ck1g1z-libssh-0.8.7-dev/lib/cmake/libssh/libssh-config.cmake:11 (message):
  File or directory
  /nix/store/06gmnf6lb9dz2jm7kjmk65plw5ck1g1z-libssh-0.8.7-dev/lib/libssh.so
  referenced by variable LIBSSH_LIBRARIES does not exist !
```

cc @ttuegel @bkchr and libssh maintainer @svanderburg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60036
