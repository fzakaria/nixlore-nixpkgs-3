From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Sun, 15 Mar 2020 21:53:17 +0000
Message-ID: <82634.rc392716496@nixpkgs.nixlore.dev>
In-Reply-To: <82634.rc392706793@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.rc392706793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r392716496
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

the goal of that line is to not have the >5GB of 3d models on hydra,
it exceeds the output limit and it's just a download - unpack - move operation

i tagged you on this because you wrote the original line and i was hoping you'd know if this fix is correct
