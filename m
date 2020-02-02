From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: fix build on aarch64
Date: Sun, 02 Feb 2020 18:54:09 +0000
Message-ID: <79106.rc373866946@nixpkgs.nixlore.dev>
In-Reply-To: <79106.patch.56dcbc391acc@nixpkgs.nixlore.dev>
References: <79106@nixpkgs.nixlore.dev> <79106.patch.56dcbc391acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79106#discussion_r373866946
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/build-bs-platform.nix b/pkgs/development/compilers/bs-platform/build-bs-platform.nix
> @@ -30,9 +30,7 @@ stdenv.mkDerivation {
>      cp ${custom-ninja}/bin/ninja vendor/ninja/snapshot/ninja.linux
>    '';
>  
> -  configurePhase = ''
> -    node scripts/ninja.js config
> -  '';
> +  dontConfigure = true;

I tracked down the issue that @bobzhang referred to in [this comment](https://github.com/NixOS/nixpkgs/pull/77726#discussion_r373833252).

Apparently running `node scripts/ninja.js config` will cause the build script to build the development version.
