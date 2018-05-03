From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] A selection of cross-compiling fixes
Date: Thu, 03 May 2018 21:41:22 +0000
Message-ID: <39420.rc185944491@nixpkgs.nixlore.dev>
In-Reply-To: <39420.patch.a09aa86ece6b@nixpkgs.nixlore.dev>
References: <39420@nixpkgs.nixlore.dev> <39420.patch.a09aa86ece6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39420#discussion_r185944491
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rng-tools/default.nix b/pkgs/tools/security/rng-tools/default.nix
> @@ -9,6 +9,9 @@ stdenv.mkDerivation rec {
>      sha256 = "13h7lc8wl9khhvkr0i3bl5j9bapf8anhqis1lcnwxg1vc2v058b0";
>    };
>  
> +  # For cross-compilation
> +  makeFlags = [ "AR:=$(AR)" ];
> +

Yes, this is needed! :grin:
```console
$ nix build -f channel:nixos-unstable --arg crossSystem '(import <nixpkgs/lib>).systems.examples.aarch64-multiplatform-musl' rng_tools                            16:40:32 on 18-05-03
error: build of '/nix/store/4sh7pnz0vwacxm7a784fyf6q6cbzjhaw-rng-tools-5-aarch64-unknown-linux-musl.drv' on 'ssh://wdietz2@presto' failed: builder for '/nix/store/4sh7pnz0vwacxm7a784fyf6q6cbzjhaw-rng-tools-5-aarch64-unknown-linux-musl.drv' failed with exit code 2
builder for '/nix/store/4sh7pnz0vwacxm7a784fyf6q6cbzjhaw-rng-tools-5-aarch64-unknown-linux-musl.drv' failed with exit code 1; last 10 log lines:
  aarch64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I.     -g -O2 -c fips.c
  rm -f librngd.a
  ar cru librngd.a fips.o
  /nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash: ar: command not found
  make[2]: *** [Makefile:440: librngd.a] Error 127
  make[2]: Leaving directory '/build/rng-tools-5'
  make[1]: *** [Makefile:672: all-recursive] Error 1
  make[1]: Leaving directory '/build/rng-tools-5'
  make: *** [Makefile:377: all] Error 2
  builder for '/nix/store/4sh7pnz0vwacxm7a784fyf6q6cbzjhaw-rng-tools-5-aarch64-unknown-linux-musl.drv' failed with exit code 2
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/4sh7pnz0vwacxm7a784fyf6q6cbzjhaw-rng-tools-5-aarch64-unknown-linux-musl.drv' failed
```
