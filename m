From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Sun, 30 Dec 2018 06:15:04 +0000
Message-ID: <53064.rc244524924@nixpkgs.nixlore.dev>
In-Reply-To: <53064.rc244524897@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.rc244524897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244524924
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -1,16 +1,25 @@
> [...]
> -else if stdenv.isAarch64 then
> -  "AARCH64"
> -else
> -  throw "Unsupported architecture";
> +# Given a stdenv, returns the edk2-valid arch.
> +envToArch = env:
> +  if env.isi686 then
> +    "IA32"

They do come often in similar sounding names, but all-caps they're pretty much the only instances :/. These ones, though, seem to be really specific to their build system.

`iso-image.nix` has those, which are not entirely equivalent, even ignoring case.

```
363   # Name used by UEFI for architectures.
364   targetArch =
365     if pkgs.stdenv.isi686 then
366       "ia32"
367     else if pkgs.stdenv.isx86_64 then
368       "x64"
369     else if pkgs.stdenv.isAarch64 then
370       "aa64"
371     else
372       throw "Unsupported architecture";
```
