From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Thu, 02 Apr 2020 17:35:22 +0000
Message-ID: <82634.rc402491545@nixpkgs.nixlore.dev>
In-Reply-To: <82634.rc402392851@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.rc402392851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r402491545
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -35,17 +35,16 @@ let
>    python = python3;
>    wxPython = python3Packages.wxPython_4_0;
>  
> -  libraries = callPackages ./libraries.nix versionConfig.libVersion;
> +in
> +stdenv.mkDerivation rec {
> +
> +  passthru.libraries = callPackages ./libraries.nix versionConfig.libVersion;

I just wanted to make sure that you understand that release.nix will not discover `kicad.libraries.footprints` on its own and that none of our tools will not check its `hydraPlatforms` for it either.

Regarding the darwin support, you, of course, don't need to implement it if you can't test or use it.
