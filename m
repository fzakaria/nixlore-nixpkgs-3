From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump patchelf and patchelfUnstable to 0.10
Date: Thu, 02 May 2019 19:09:51 +0000
Message-ID: <58715.rc280557873@nixpkgs.nixlore.dev>
In-Reply-To: <58715.patch.59bed0a7b324@nixpkgs.nixlore.dev>
References: <58715@nixpkgs.nixlore.dev> <58715.patch.59bed0a7b324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58715#discussion_r280557873
X-GitHub-Login: grahamc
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

@edolstra do you know why tests might be failing unless it is building for musl?
