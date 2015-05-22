From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jailbreak-cabal is broken in release-14.12
Date: Fri, 22 May 2015 12:01:54 +0000
Message-ID: <7940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7940
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure whether I did anything wrong, but this seems to have something to do with the recently updated [revision](https://hackage.haskell.org/package/jailbreak-cabal-1.1/revisions/)

```
/srv/projects/nixpkgs-release-14.12 nix-build ./default.nix -A haskellngPackages.jailbreak-cabal --show-trace --verbose  
evaluating file ‘/nix/store/48gk0m0xpfzwh0k2ahv1grnvh3pgchmv-nix-1.9pre4074_e659978/share/nix/corepkgs/derivation.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/top-level/all-packages.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/stdenv/adapters.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/build-support/trivial-builders.nix’
evaluating file ‘/home/phunehehe/.nixpkgs/config.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/default.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/trivial.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/lists.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/strings.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/strings-with-deps.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/attrsets.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/sources.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/options.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/types.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/meta.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/debug.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/misc.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/modules.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/systems.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/customisation.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/stdenv/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/stdenv/linux/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/stdenv/generic/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/top-level/haskell-ng.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/servers/x11/xorg/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/haskell-modules/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/haskell-modules/hackage-packages.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/haskell-modules/configuration-common.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/desktops/gnome-2/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/haskell-modules/generic-builder.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/compilers/ghc/7.8.4.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/compilers/ghc/7.4.2-binary.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/lib/platforms.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/haskell-modules/lib.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/build-support/gcc-wrapper/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/tools/misc/binutils/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/glibc/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/glibc/common.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/compilers/gcc/4.8/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/cloog/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/isl/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/libelf/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/zlib/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/gtk+/2.x.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/servers/x11/xorg/overrides.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/misc/cups/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/tools/misc/coreutils/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/acl/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/shells/bash/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/shells/bash/bash-4.3-patches.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/tools/parsing/bison/3.x.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/tools/misc/gnum4/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/stdenv/linux/bootstrap/x86_64.nix’
|   evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/stdenv/linux/bootstrap/i686.nix’
evaluating file ‘/nix/store/48gk0m0xpfzwh0k2ahv1grnvh3pgchmv-nix-1.9pre4074_e659978/share/nix/corepkgs/fetchurl.nix’
evaluating file ‘/nix/store/48gk0m0xpfzwh0k2ahv1grnvh3pgchmv-nix-1.9pre4074_e659978/share/nix/corepkgs/config.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/tools/misc/patchelf/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/build-support/fetchurl/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/build-support/fetchurl/mirrors.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/os-specific/linux/paxctl/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/os-specific/linux/kernel-headers/3.12.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/interpreters/perl/5.20/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/top-level/platforms.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/tools/compression/xz/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/tools/misc/texinfo/5.2.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/tools/system/which/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/gettext/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/gmp/5.1.x.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/mpfr/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/mpc/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/tools/compression/gzip/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/tools/compression/bzip2/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/attr/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/tools/text/diffutils/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/tools/misc/findutils/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/tools/text/gawk/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/libsigsegv/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/tools/build-managers/gnumake/3.82/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/tools/text/gnused/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/tools/archivers/gnutar/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/tools/text/gnugrep/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/pcre/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/tools/text/gnupatch/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/applications/editors/ed/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/stdenv/common-path.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/tools/networking/curl/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/openssl/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/libssh2/default.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/glibc/locales.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/gmp/4.3.2.nix’
evaluating file ‘/srv/projects/nixpkgs-release-14.12/pkgs/development/libraries/ncurses/default.nix’
derivation is /nix/store/1h919zagjvppdyzwapk0brp89x3pxb66-jailbreak-cabal-1.1.drv
these derivations will be built:
  /nix/store/a446vf31pcsaqdw62xmckzhcc02jwqwa-jailbreak-cabal-1.1.tar.gz.drv
  /nix/store/mn8mcll0ypq0izskklwnn8xwiyibj576-jailbreak-cabal.cabal.drv
  /nix/store/1h919zagjvppdyzwapk0brp89x3pxb66-jailbreak-cabal-1.1.drv
building path(s) ‘/nix/store/5smjhv0kz63142k3ki2il3vj8rxiby5d-jailbreak-cabal-1.1.tar.gz’

trying http://hackage.haskell.org/package/jailbreak-cabal-1.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  1688  100  1688    0     0   3408      0 --:--:-- --:--:-- --:--:--  3408
scanning for references inside ‘/nix/store/5smjhv0kz63142k3ki2il3vj8rxiby5d-jailbreak-cabal-1.1.tar.gz’
building path(s) ‘/nix/store/pxsf1fyfzxll3ypn8wic86w7nq6fvkk8-jailbreak-cabal.cabal’

trying http://hackage.haskell.org/package/jailbreak-cabal-1.1/jailbreak-cabal.cabal
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   935    0   935    0     0   3682      0 --:--:-- --:--:-- --:--:--  3755
scanning for references inside ‘/nix/store/pxsf1fyfzxll3ypn8wic86w7nq6fvkk8-jailbreak-cabal.cabal’
output path ‘/nix/store/pxsf1fyfzxll3ypn8wic86w7nq6fvkk8-jailbreak-cabal.cabal’ should have sha256 hash ‘1rw7hc5czd3avz1jxng2rcc04mx39wbk7b0f6ip7nqxjq34m3qkz’, instead has ‘09aq9gj1b5mb28hk4nbm15wps5zmsmdsicksai4fvyc8zl7fps63’
cannot build derivation ‘/nix/store/1h919zagjvppdyzwapk0brp89x3pxb66-jailbreak-cabal-1.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/1h919zagjvppdyzwapk0brp89x3pxb66-jailbreak-cabal-1.1.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7940
