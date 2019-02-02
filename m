From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium: 0.27.4 -> 0.28.3
Date: Sat, 02 Feb 2019 05:23:27 +0000
Message-ID: <55069.rc253254790@nixpkgs.nixlore.dev>
In-Reply-To: <55069.rc253251821@nixpkgs.nixlore.dev>
References: <55069@nixpkgs.nixlore.dev> <55069.rc253251821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55069#discussion_r253254790
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/trilium/default.nix b/pkgs/applications/office/trilium/default.nix
> @@ -10,18 +10,26 @@ let
> [...]
>      categories = "Office";
>    };
> +  version = "0.28.3";
> +
> +  # Fetch from source repo, no longer included in release.
> +  # (they did special-case icon.png but we want the scalable svg)
> +  # Use the version here to ensure we get any changes.
> +  trilium_svg = fetchurl {

Yeah with `src*` it implies it being a source archive being unpacked with the stuff in [unpackPhase](https://github.com/NixOS/nixpkgs/blob/bdc70034399d3863d7c4f0f4351efe3a8c606c50/pkgs/stdenv/generic/setup.sh#L844). :+1: 

And we're just fetching a little svg we need.
