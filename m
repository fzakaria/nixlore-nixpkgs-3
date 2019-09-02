From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump patchelf and patchelfUnstable to 0.10
Date: Mon, 02 Sep 2019 07:38:46 +0000
Message-ID: <58715.rc319838081@nixpkgs.nixlore.dev>
In-Reply-To: <58715.rc280557873@nixpkgs.nixlore.dev>
References: <58715@nixpkgs.nixlore.dev> <58715.rc280557873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58715#discussion_r319838081
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/unstable.nix b/pkgs/development/tools/misc/patchelf/unstable.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ autoreconfHook ];
>    buildInputs = [ ];
>  
> -  doCheck = !stdenv.isDarwin;
> +  doCheck = stdenv.hostPlatform.isMusl;

`nix-build -A patchelfUnstable` should work
