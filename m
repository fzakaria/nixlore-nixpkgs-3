From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Sun, 15 Mar 2020 22:29:23 +0000
Message-ID: <82634.rc392719665@nixpkgs.nixlore.dev>
In-Reply-To: <82634.rc392706793@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.rc392706793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r392719665
X-GitHub-Login: veprbl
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

The goal is also to have the default `kicad` being built on Hydra without a failure. If we think that setting `meta.hydraPlatforms` will prevent Hydra from downloading packages3d, then it will also prevent `kicad` from being built there, which is not the best. This is formally okay to merge for ZHF, of course.
