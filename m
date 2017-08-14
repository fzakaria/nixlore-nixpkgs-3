From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages.sysdig: broken, missing curl/curlbuild.h
Date: Mon, 14 Aug 2017 07:36:27 +0000
Message-ID: <28250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28250
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I try to build `linuxPackages.sysdig` on the latest stable `nixpkgs`, I get the following error:

```
[ 59%] Building CXX object userspace/libsinsp/CMakeFiles/sinsp.dir/marathon_http.cpp.o
/tmp/nix-build-sysdig-0.15.0.drv-0/sysdig-0.15.0/userspace/libsinsp/marathon_http.cpp:10:28: fatal error: curl/curlbuild.h: No such file or directory
compilation terminated.
make[2]: *** [userspace/libsinsp/CMakeFiles/sinsp.dir/build.make:1047: userspace/libsinsp/CMakeFiles/sinsp.dir/marathon_http.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:517: userspace/libsinsp/CMakeFiles/sinsp.dir/all] Error 2
make: *** [Makefile:150: all] Error 2
builder for ‘/nix/store/4ws62lyvffyqam1d6srbcg39d7fn3rbi-sysdig-0.15.0.drv’ failed with exit code 2
error: build of ‘/nix/store/4ws62lyvffyqam1d6srbcg39d7fn3rbi-sysdig-0.15.0.drv’ failed
```


### Steps to reproduce

```bash
$ git clone https://github.com/NixOS/nixpkgs
$ cd nixpkgs
$ git remote add channels git://github.com/NixOS/nixpkgs-channels.git
$ git remote update channels
$ git checkout channels/nixos-17.03
$ nix-build -E "with (import ./. {}); pkgs.callPackage linuxPackages.sysdig {}"
```



## Technical details

* System: `17.03.1694.81628ce54f (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.13`
* Nixpkgs version: `commit 81628ce54f703fd518432ec3b429083cb183d747`
* Sandboxing enabled: `build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28250
