From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] frogatto: init at 0.0.2018-12-09
Date: Tue, 01 Jan 2019 23:04:29 +0000
Message-ID: <52989.rc244650361@nixpkgs.nixlore.dev>
In-Reply-To: <52989.patch.f457bdbfdba8@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev> <52989.patch.f457bdbfdba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989#discussion_r244650361
X-GitHub-Login: worldofpeace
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

> https://github.com/NixOS/nixpkgs/pull/52989#issuecomment-450760496

These attributes are only accessible in this derivation.

You'd need move these to all-packages.nix like

```
anura-engine = callPackage ../games/frogatto/engine.nix { }; # remember alphabetical

 
frogatto-data = callPackage ../games/frogatto/data.nix { };
```
And then use that attribute in here.
