From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce hardware/bladeRF module
Date: Sun, 28 Oct 2018 18:39:47 +0000
Message-ID: <47297.rc228759647@nixpkgs.nixlore.dev>
In-Reply-To: <47297.patch.7112cd88220d@nixpkgs.nixlore.dev>
References: <47297@nixpkgs.nixlore.dev> <47297.patch.7112cd88220d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47297#discussion_r228759647
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbladeRF/default.nix b/pkgs/development/libraries/libbladeRF/default.nix
> @@ -21,6 +21,11 @@ stdenv.mkDerivation rec {
>    # Fixup shebang
>    prePatch = "patchShebangs host/utilities/bladeRF-cli/src/cmd/doc/generate.bash";
>  
> +  # Fixes macos and freebsd compilation issue.
> +  # This is fixed upstream but hasn't been released yet.
> +  # https://github.com/Nuand/bladeRF/commit/0cb4ea888543b2dc75b876f7024e180854fbe9c3
> +  patches = ./fix-OSX-and-FreeBSD-compilation-issue.patch;

It is better to use `fetchPatch` here instead of providing the file.
