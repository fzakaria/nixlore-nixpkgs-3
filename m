From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add maps to SC2
Date: Wed, 13 Feb 2019 21:48:02 +0000
Message-ID: <55629.rc256603084@nixpkgs.nixlore.dev>
In-Reply-To: <55629.rc256602897@nixpkgs.nixlore.dev>
References: <55629@nixpkgs.nixlore.dev> <55629.rc256602897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55629#discussion_r256603084
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/sc2-headless/maps.nix b/pkgs/applications/science/machine-learning/sc2-headless/maps.nix
> @@ -1,11 +1,48 @@
>  { fetchzip
>  }:
> -
> +let
> +  fetchzip' = args: (fetchzip args).overrideAttrs (old: { UNZIP = "-P iagreetotheeula"; });

Yep
