From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gazebo doesn't find boost
Date: Mon, 17 Apr 2017 12:07:20 +0000
Message-ID: <24965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24965
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Boost libraries not found at run time.

### Steps to reproduce
```
$ nix-shell -p gazebo
......

$ gazebo
/nix/store/flmlfcg9ambpi54aq4m7lzmh6wbzg1x0-gazebo-6.5.1/bin/gzclient: error while loading shared libraries: libboost_system.so.1.62.0: cannot open shared object file: No such file or directory

$ LD_LIBRARY_PATH=/nix/store/07br8gbzckc1bdlnvzh74nfzwxbia3hx-boost-1.62.0/lib/ gazebo
(works)
```
## Technical details
```
$ nixos-version
17.03.git.ac3cae0 (Gorilla)

$ nix-env --version
nix-env (Nix) 1.11.8

$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03.git.ac3cae0631"
```
(Nothing related is changed in the nixpkg: https://github.com/husnoo/nixpkgs/commit/ac3cae063135b1010d118b8d1dd643b422e64465)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24965
