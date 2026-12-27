From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] djv: 3.1.1 -> 3.8.0, dependencies update, add VuiMuich to maintainers
Date: Sun, 27 Dec 2026 15:13:06 +0000
Message-ID: <604187.rc5066969239@nixpkgs.nixlore.dev>
In-Reply-To: <604187.patch.386a822abd7d@nixpkgs.nixlore.dev>
References: <604187@nixpkgs.nixlore.dev> <604187.patch.386a822abd7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604187#discussion_r5066969239
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227151306.-hoJexqrS64lIf3muj38GCppYW3720i7SmPxjFoE2lA@z>

> diff --git a/pkgs/by-name/dj/djv/package.nix b/pkgs/by-name/dj/djv/package.nix
> @@ -62,17 +59,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    sdl3
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "DJV_TLRENDER_PACKAGE" true)
>    ];
>  
> +  postPatch = ''

`postPatch` should be right after `src`.
