From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luajit, lmdb: cross-compilation fixes
Date: Thu, 21 Feb 2019 11:08:56 +0000
Message-ID: <56143.rc258881346@nixpkgs.nixlore.dev>
In-Reply-To: <56143.rc258875709@nixpkgs.nixlore.dev>
References: <56143@nixpkgs.nixlore.dev> <56143.rc258875709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56143#discussion_r258881346
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -20,24 +20,23 @@ stdenv.mkDerivation rec {
> [...]
>    configurePhase = false;
>  
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +    "DEFAULT_CC=cc"
> +    "CROSS=${stdenv.cc.targetPrefix}"
> +    # TODO: when pointer size differs, we would need e.g. -m32
> +    "HOST_CC=${buildPackages.stdenv.cc}/bin/cc"

```
$ nix build -f . --arg crossSystem '(import ./lib).systems.examples.aarch64-multiplatform' glibc
...
  make  -C localedata install-locales
  make[2]: Entering directory '/build/glibc-2.27/localedata'
  .././scripts/mkinstalldirs /nix/store/7lddwdrcjn2c6b5zdwcslv3wpkf3bbfz-glibc-2.27-aarch64-unknown-linux-gnu/lib/locale
  mkdir -p -- /nix/store/7lddwdrcjn2c6b5zdwcslv3wpkf3bbfz-glibc-2.27-aarch64-unknown-linux-gnu/lib/locale
  C.UTF-8.../build/build/elf/ld-linux-aarch64.so.1: line 1: syntax error: unexpected word (expecting ")")
  make[2]: *** [Makefile:212: install-C.UTF-8/UTF-8] Error 2
```
I guess we should move that into a separate thread, though.
