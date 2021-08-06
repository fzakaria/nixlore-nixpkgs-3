From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 07:27:27 +0000
Message-ID: <66415.rc684010989@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r684010989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/deliantra/default.nix b/pkgs/games/deliantra/default.nix
> @@ -0,0 +1,10 @@
> [...]
> +let
> +  callPackage = pkgs.callPackage;
> +in {
> +  deliantra-server = callPackage ./deliantra-server.nix {};
> +  deliantra-arch = callPackage ./deliantra-arch.nix {};
> +  deliantra-maps = callPackage ./deliantra-maps.nix {};
> +  deliantra-data = callPackage ./deliantra-data.nix {};
> +}

All this could also be in top-level.
