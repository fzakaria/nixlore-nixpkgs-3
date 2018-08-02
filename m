From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: include pcre.h (KhronosGroup/OpenCOLLADA#570)
Date: Thu, 02 Aug 2018 02:03:22 +0000
Message-ID: <44126.rc207083008@nixpkgs.nixlore.dev>
In-Reply-To: <44126.rc207081104@nixpkgs.nixlore.dev>
References: <44126@nixpkgs.nixlore.dev> <44126.rc207081104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44126#discussion_r207083008
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencollada/default.nix b/pkgs/development/libraries/opencollada/default.nix
> @@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  patches = [ ./pcre.patch ];
> +
>    patchPhase = lib.optionalString stdenv.isDarwin ''

Oh didn't see patchPhase, just added it to patchPhase
