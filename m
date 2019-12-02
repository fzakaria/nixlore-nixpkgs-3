From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripasso-cursive: unstable-2019-08-27 -> 0.3.0
Date: Mon, 02 Dec 2019 13:33:20 +0000
Message-ID: <72188.c560398353@nixpkgs.nixlore.dev>
In-Reply-To: <72188@nixpkgs.nixlore.dev>
References: <72188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72188#issuecomment-560398353
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note: ripasso-cursive builds fine on macOS with `nix-build -A ripasso-cursive`.

but nix-review fails on macOS. Maybe due to stdenv-darwin/setup not having gnutar in the PATH:

UPDATE: This appears to be caused by nix-review using `nix-build --option build-use-sandbox true`, which might not be supported on macOS.

```
$ nix-shell -p nix-review --run "nix-review pr 72188"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/72188/head:refs/nix-review/1
$ git worktree add /Users/user/.cache/nix-review/pr-72188-1/nixpkgs 8d0263863a806af0a6bb66b09d849243e65e6a15
Preparing worktree (detached HEAD 8d0263863a8)
Updating files: 100% (20386/20386), done.
HEAD is now at 8d0263863a8 Merge pull request #74824 from jojosch/dbeaver_6.3.0
$ git merge --no-commit 2523a7f377d8d7fcd09c5e861b6346e162556aed
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /Users/user/.cache/nix-review/pr-72188-1/build.nix
builder for '/nix/store/dd133ml884435n7byw2rgzr71f9gfgyn-source.drv' failed with exit code 1; last 10 log lines:
                                   Dload  Upload   Total   Spent    Left  Speed
  100   129    0   129    0     0    360      0 --:--:-- --:--:-- --:--:--   360
  100  115k    0  115k    0     0   114k      0 --:--:--  0:00:01 --:--:--  210k
  unpacking source archive /private/var/folders/g1/y968ywwx2s9c016g26_dbpcm0000gn/T/nix-build-source.drv-0/release-0.3.0.tar.gz
  dyld: Library not loaded: @rpath/CoreFoundation.framework/Versions/A/CoreFoundation
    Referenced from: /nix/store/rrg9ab9wnnd0n9hkl55miah824vv1xjq-gettext-0.20.1/lib/libintl.8.dylib
    Reason: no suitable image found.  Did find:
   /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
  /nix/store/ggw6axmdf4bg17z2pc2zaxpd1fjhsy3d-stdenv-darwin/setup: line 836:   687 Abort trap: 6           tar xf "$fn"
  do not know how to unpack source archive /private/var/folders/g1/y968ywwx2s9c016g26_dbpcm0000gn/T/nix-build-source.drv-0/release-0.3.0.tar.gz
cannot build derivation '/nix/store/zz9jv5havdgas57g382qlmh8drdqwndb-ripasso-cursive-0.3.0-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vdh81mx9is33q034kpjry94c0nqgzaxw-ripasso-cursive-0.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gqxyd9jpc5lslcyxv22c8cx1igfvjffn-env.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/gqxyd9jpc5lslcyxv22c8cx1igfvjffn-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72188
1 package failed to build:
ripasso-cursive

[0.0 MiB DL]
error: build log of '/nix/store/vdh81mx9is33q034kpjry94c0nqgzaxw-ripasso-cursive-0.3.0.drv' is not available
$ nix-shell /Users/user/.cache/nix-review/pr-72188-1/shell.nix
```
