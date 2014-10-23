From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix python26Packages.sqlite3
Date: Thu, 23 Oct 2014 21:23:01 +0000
Message-ID: <4646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4646
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest `sqlite3` update breaks `python26Packages.sqlite3` (127f5f1):

```
nix-build -vvv -A python26Packages.sqlite3

checking for resize_term... no
checking for resizeterm... no
checking for /dev/ptmx... yes
checking for /dev/ptc... no
checking for %zd printf() format support... yes
checking for socklen_t... yes
checking for build directories... done
configure: creating ./config.status
config.status: creating Makefile.pre
config.status: creating Modules/Setup.config
config.status: creating pyconfig.h
creating Modules/Setup
creating Modules/Setup.local
creating Makefile
building
ln: failed to create symbolic link './pyconfig.h': File exists
|   |   building of `/nix/store/yv65gb12a6x5lxn2kmj55r0abyf4kwmm-python-sqlite3-2.6.9.drv': got EOF
|   |   building of `/nix/store/yv65gb12a6x5lxn2kmj55r0abyf4kwmm-python-sqlite3-2.6.9.drv': woken up
|   |   building of `/nix/store/yv65gb12a6x5lxn2kmj55r0abyf4kwmm-python-sqlite3-2.6.9.drv': build done
|   |   builder process for `/nix/store/yv65gb12a6x5lxn2kmj55r0abyf4kwmm-python-sqlite3-2.6.9.drv' finished
|   |   killing all processes running under uid `30001'
|   |   recursively deleting path `/tmp/nix-build-python-sqlite3-2.6.9.drv-1'
|   |   builder for `/nix/store/yv65gb12a6x5lxn2kmj55r0abyf4kwmm-python-sqlite3-2.6.9.drv' failed with exit code 1
|   |   lock released on `/nix/store/qlq92h0mihy8hwcj70m0iy99vzljwbsi-python-sqlite3-2.6.9.lock'
|   |   building of `/nix/store/yv65gb12a6x5lxn2kmj55r0abyf4kwmm-python-sqlite3-2.6.9.drv': done
|   building of `/nix/store/yv65gb12a6x5lxn2kmj55r0abyf4kwmm-python-sqlite3-2.6.9.drv': goal destroyed
error: build of `/nix/store/yv65gb12a6x5lxn2kmj55r0abyf4kwmm-python-sqlite3-2.6.9.drv' failed
```

I think we no longer need this workaround. This fixes the issue for me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4646
base-commit: a5b69c0a02450a1009b717c6f989a5c2700f40bd
