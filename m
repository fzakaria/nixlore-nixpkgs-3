From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Sat, 05 Jan 2019 17:31:24 +0000
Message-ID: <53300.rc245483505@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc245074419@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc245074419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r245483505
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/mods.nix b/pkgs/games/openra/mods.nix
> @@ -0,0 +1,246 @@
> +{ buildOpenRAMod, fetchFromGitHub, extraPostFetch }:
> +
> +{

`recurseIntoAttrs` is needed for `nix-env` and Hydra to find the derivations
