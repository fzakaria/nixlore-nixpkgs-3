From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Sun, 30 Dec 2018 06:12:12 +0000
Message-ID: <53064.rc244524897@nixpkgs.nixlore.dev>
In-Reply-To: <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.patch.e70532c32801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244524897
X-GitHub-Login: matthewbauer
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

These keep showing up. We probably should put them in lib/systems/ as ```uefiShortName``` or something to avoid the duplication.
