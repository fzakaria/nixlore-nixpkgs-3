From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake builds can't find `pthread.h`
Date: Thu, 28 Nov 2019 14:44:25 +0000
Message-ID: <74303.c559519904@nixpkgs.nixlore.dev>
In-Reply-To: <74303@nixpkgs.nixlore.dev>
References: <74303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74303#issuecomment-559519904
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs on  develop [$]
➜ git fetch upstream master
git resremote: Enumerating objects: 692, done.
remote: Counting objects: 100% (692/692), done.
remote: Compressing objects: 100% (30/30), done.
remote: Total 1245 (delta 675), reused 663 (delta 662), pack-reused 553
Receiving objects: 100% (1245/1245), 744.49 KiB | 8.09 MiB/s, done.
Resolving deltas: 100% (895/895), completed with 324 local objects.
tFrom https://github.com/NixOS/nixpkgs
 * branch                    master     -> FETCH_HEAD
   008da72fcab..059faab65ae  master     -> upstream/master

nixpkgs on  develop [$] took 2s
➜ git reset --hard upstream/master
HEAD is now at 059faab65ae Merge pull request #73803 from andir/buildRustCrate-lib-output

nixpkgs on  develop [⇕$]
➜ git fetch upstream master
From https://github.com/NixOS/nixpkgs
 * branch                    master     -> FETCH_HEAD

nixpkgs on  develop [⇕$]
➜ git reset --hard upstream/master
HEAD is now at 059faab65ae Merge pull request #73803 from andir/buildRustCrate-lib-output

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
```
