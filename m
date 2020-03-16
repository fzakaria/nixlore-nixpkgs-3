From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Mon, 16 Mar 2020 00:27:45 +0000
Message-ID: <82634.rc392731796@nixpkgs.nixlore.dev>
In-Reply-To: <82634.rc392706793@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.rc392706793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r392731796
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/libraries.nix b/pkgs/applications/science/electronics/kicad/libraries.nix
> @@ -35,7 +35,7 @@ in
>    templates = mkLib "templates" { };
>    footprints = mkLib "footprints" { };
>    packages3d = mkLib "packages3d" {
> -    hydraPlatforms = []; # this is a ~1 GiB download, occupies ~5 GiB in store
> +    meta.hydraPlatforms = []; # this is a ~1 GiB download, occupies ~5 GiB in store

unfortunately i don't know how to achieve the desired effect.  

at least `kicad-base` should be built by hydra, but isn't because it's not user usable so i don't want it in all-packages.nix  
everything else is just downloads and default.nix (`kicad` and `kicad-unstable`) just wraps base with libraries

if there was a way to make the sub-packages build on their own, i'd mark all but base package (and the 18n one (a direct dependency)) as hydraPlatforms = [];

as there is no build-time dependency on the content of `kicad-packages3d`, maybe there's another way of resolving this?
