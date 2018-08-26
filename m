From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: add supports, xkdb, and many fixes
Date: Sun, 26 Aug 2018 18:50:27 +0000
Message-ID: <45657.rc212835457@nixpkgs.nixlore.dev>
In-Reply-To: <45657.patch.866f9bb578d4@nixpkgs.nixlore.dev>
References: <45657@nixpkgs.nixlore.dev> <45657.patch.866f9bb578d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45657#discussion_r212835457
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navit/default.nix b/pkgs/applications/misc/navit/default.nix
> @@ -21,34 +31,54 @@ stdenv.mkDerivation rec {
> [...]
>    # we dont want blank screen by defaut
>    postInstall = ''
> +    # copy a better configuration for nixos desktop
> +    cp "${./navit.xml}" $out/share/navit/
>      # emulate DSAMPLE_MAP
> -    mkdir -p $out/share/navit/maps/maps
> +    mkdir -p $out/share/navit/maps/
>      bzcat "${sample_map}" | $out/bin/maptool "$out/share/navit/maps/osm_bbox_11.3,47.9,11.7,48.2.bin"

Here too
