From: "vu3rdd" <vu3rdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not work when bashCompletion is enabled
Date: Tue, 28 Apr 2015 13:31:13 +0000
Message-ID: <7611.c97065279@nixpkgs.nixlore.dev>
In-Reply-To: <7611@nixpkgs.nixlore.dev>
References: <7611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7611#issuecomment-97065279
X-GitHub-Login: vu3rdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti  This is the output with `bashCompletion` in the systemPackages and `programs.bash.enableCompletion = true;` and `nix-shell -v -p hello`. 
I also tried the log with `bashCompletion` removed from systemPackages and did a diff of the log file generated, but it is exactly the same.

```
evaluating file ‘/nix/store/b68f8byrg1ibybixhjl8s3c6vvk0y6ld-nix-1.8/share/nix/corepkgs/derivation.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/default.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/top-level/all-packages.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/stdenv/adapters.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/build-support/trivial-builders.nix’
evaluating file ‘/home/ram/.nixpkgs/config.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/default.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/trivial.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/strings.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/strings-with-deps.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/sources.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/options.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/meta.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/debug.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/misc.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/systems.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/customisation.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/stdenv/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/stdenv/linux/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/stdenv/generic/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/compression/gzip/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/servers/x11/xorg/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/licenses.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/platforms.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/stdenv/linux/bootstrap/x86_64.nix’
|   evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/stdenv/linux/bootstrap/i686.nix’
evaluating file ‘/nix/store/b68f8byrg1ibybixhjl8s3c6vvk0y6ld-nix-1.8/share/nix/corepkgs/fetchurl.nix’
evaluating file ‘/nix/store/b68f8byrg1ibybixhjl8s3c6vvk0y6ld-nix-1.8/share/nix/corepkgs/config.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/tools/misc/patchelf/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/build-support/cc-wrapper/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/tools/misc/binutils/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/zlib/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/build-support/fetchurl/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/build-support/fetchurl/mirrors.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/compression/xz/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/os-specific/linux/paxctl/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/glibc/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/glibc/common.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/os-specific/linux/kernel-headers/3.12.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/interpreters/perl/5.20/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/top-level/platforms.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/compilers/gcc/4.8/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/cloog/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/isl/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/libelf/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/misc/coreutils/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/acl/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/tools/misc/texinfo/5.2.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/system/which/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/gettext/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/gmp/5.1.x.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/tools/misc/gnum4/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/mpfr/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/libmpc/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/compression/bzip2/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/shells/bash/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/shells/bash/bash-4.3-patches.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/tools/parsing/bison/3.x.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/attr/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/text/diffutils/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/misc/findutils/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/text/gawk/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/libsigsegv/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/tools/build-managers/gnumake/4.1/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/text/gnused/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/archivers/gnutar/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/text/gnugrep/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/pcre/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/text/gnupatch/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/applications/editors/ed/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/stdenv/common-path.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/applications/misc/hello/ex-2/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/networking/curl/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/openssl/default.nix’
evaluating file ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/libraries/libssh2/default.nix’
```
