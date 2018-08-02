From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: include pcre.h (KhronosGroup/OpenCOLLADA#570)
Date: Thu, 02 Aug 2018 01:47:50 +0000
Message-ID: <44126.rc207081104@nixpkgs.nixlore.dev>
In-Reply-To: <44126.patch.6f62bf31c197@nixpkgs.nixlore.dev>
References: <44126@nixpkgs.nixlore.dev> <44126.patch.6f62bf31c197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44126#discussion_r207081104
X-GitHub-Login: matthewbauer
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

@eadwu Change this to postPatch and it should fix macOS building.
