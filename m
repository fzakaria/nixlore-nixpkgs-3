From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake builds can't find `pthread.h`
Date: Fri, 29 Nov 2019 17:59:36 +0000
Message-ID: <74303.c559856123@nixpkgs.nixlore.dev>
In-Reply-To: <74303@nixpkgs.nixlore.dev>
References: <74303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74303#issuecomment-559856123
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I modified the `NIX_PATH` to point to my local copy.

```
nixpkgs on  develop [⇕$]
➜ git fetch upstream master
From https://github.com/NixOS/nixpkgs
 * branch                    master     -> FETCH_HEAD
g%

nixpkgs on  develop [⇕$]
➜ git reset --hard upstream/master
HEAD is now at d016a507ea5 ocamlPackages.{owl-base,owl}: init at 0.7.1

nixpkgs on  develop [⇕$]
➜ echo $NIX_PATH
/etc/nixos:nixpkgs=$HOME/nixpkgs:nixpkgs-overlays=$HOME/nixos-configuration/overlays:nixos-config=$HOME/nixos-configuration/machines/windows

nixpkgs on  develop [⇕$]
➜ nix build nixpkgs.polybar
builder for '/nix/store/0rkjb0fw1gcjk0jxyk8rbmh689wsnp91-polybar-3.4.1.drv' failed with exit code 1; last 10 log lines:
  Call Stack (most recent call first):
    /nix/store/k51qmb95hjvdqd0mk1rb3nba5dmwhnv4-cmake-3.15.4/share/cmake-3.15/Modules/FindPackageHandleStandardArgs.cmake:378 (_FPHSA_FAILURE_MESSAGE)
    /nix/store/k51qmb95hjvdqd0mk1rb3nba5dmwhnv4-cmake-3.15.4/share/cmake-3.15/Modules/FindThreads.cmake:220 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
    cmake/03-libs.cmake:5 (find_package)
    CMakeLists.txt:53 (include)


  -- Configuring incomplete, errors occurred!
  See also "/build/source/build/CMakeFiles/CMakeOutput.log".
  See also "/build/source/build/CMakeFiles/CMakeError.log".
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/0rkjb0fw1gcjk0jxyk8rbmh689wsnp91-polybar-3.4.1.drv' failed

nixpkgs on  develop [⇕$] took 4s
➜ nix build -f . polybar
builder for '/nix/store/0rkjb0fw1gcjk0jxyk8rbmh689wsnp91-polybar-3.4.1.drv' failed with exit code 1; last 10 log lines:
  Call Stack (most recent call first):
    /nix/store/k51qmb95hjvdqd0mk1rb3nba5dmwhnv4-cmake-3.15.4/share/cmake-3.15/Modules/FindPackageHandleStandardArgs.cmake:378 (_FPHSA_FAILURE_MESSAGE)
    /nix/store/k51qmb95hjvdqd0mk1rb3nba5dmwhnv4-cmake-3.15.4/share/cmake-3.15/Modules/FindThreads.cmake:220 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
    cmake/03-libs.cmake:5 (find_package)
    CMakeLists.txt:53 (include)


  -- Configuring incomplete, errors occurred!
  See also "/build/source/build/CMakeFiles/CMakeOutput.log".
  See also "/build/source/build/CMakeFiles/CMakeError.log".
[0 built (1 failed)]
error: build of '/nix/store/0rkjb0fw1gcjk0jxyk8rbmh689wsnp91-polybar-3.4.1.drv' failed
```
