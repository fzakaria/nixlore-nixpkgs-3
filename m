From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] frogatto: init at 0.0.2018-12-09
Date: Wed, 02 Jan 2019 09:58:19 +0000
Message-ID: <52989.rc244695415@nixpkgs.nixlore.dev>
In-Reply-To: <52989.rc244650361@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev> <52989.rc244650361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989#discussion_r244695415
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/frogatto/default.nix b/pkgs/games/frogatto/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, buildEnv, stdenv, callPackage, makeWrapper, makeDesktopItem }:
> +
> +let
> +  description = "Action-adventure game, starring a certain quixotic frog";
> +  engine = callPackage ./engine.nix { };
> +  data = callPackage ./data.nix { };

The engine in its current form would not be useful for other consumers of the engine anyway.
