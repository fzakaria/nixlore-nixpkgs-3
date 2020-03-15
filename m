From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Sun, 15 Mar 2020 19:57:52 +0000
Message-ID: <82634.rc392706793@nixpkgs.nixlore.dev>
In-Reply-To: <82634.patch.95e4e33bdfd0@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.patch.95e4e33bdfd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r392706793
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

Since we have
https://github.com/NixOS/nixpkgs/blob/f241aa6910450c3a54c8cf5bf0c501f72e09dcef/pkgs/applications/science/electronics/kicad/default.nix#L12
this line should probably be removed.
