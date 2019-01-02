From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 05:08:51 +0000
Message-ID: <53064.rc244663623@nixpkgs.nixlore.dev>
In-Reply-To: <53064.rc244657673@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.rc244657673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244663623
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -1,16 +1,25 @@
> [...]
> -  "IA32"
> -else if stdenv.isx86_64 then
> -  "X64"
> -else if stdenv.isAarch64 then
> -  "AARCH64"
> -else
> -  throw "Unsupported architecture";
> +# Given a stdenv, returns the edk2-valid arch.

OK wow. Perils of typing on the phone. Sorry.

> probably should can it that not env too.

should be

> probably should call it that [i.e. `platform`], not `env`, too.
