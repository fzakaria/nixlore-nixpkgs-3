From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium: 0.27.4 -> 0.28.3
Date: Sat, 02 Feb 2019 03:26:38 +0000
Message-ID: <55069.rc253251833@nixpkgs.nixlore.dev>
In-Reply-To: <55069.rc253251821@nixpkgs.nixlore.dev>
References: <55069@nixpkgs.nixlore.dev> <55069.rc253251821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55069#discussion_r253251833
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

Then you'd also not need to move `version`out.
