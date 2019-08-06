From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump patchelf and patchelfUnstable to 0.10
Date: Tue, 06 Aug 2019 12:27:56 +0000
Message-ID: <58715.rc311033769@nixpkgs.nixlore.dev>
In-Reply-To: <58715.rc280557873@nixpkgs.nixlore.dev>
References: <58715@nixpkgs.nixlore.dev> <58715.rc280557873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58715#discussion_r311033769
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

We should merge this before 19.09, it seems like hydra doesn't build with musl though. Maybe that never worked?
