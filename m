From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: Add a NixOS service
Date: Wed, 22 Nov 2017 08:20:53 +0000
Message-ID: <31880.rc152493335@nixpkgs.nixlore.dev>
In-Reply-To: <31880.patch.cb46b2eacdf6@nixpkgs.nixlore.dev>
References: <31880@nixpkgs.nixlore.dev> <31880.patch.cb46b2eacdf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31880#discussion_r152493335
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/arangodb.nix b/nixos/modules/services/databases/arangodb.nix
> @@ -0,0 +1,69 @@
> +{ config, lib, pkgs, ... }:
> +let
> +  cfg = config.services.arangodb;
> +  stateDir = "/var/lib/arango";

wouldn't make it sense to add an option for this (when I `grep` over nixpkgs, it seems as the services that require a `statePath` also provide an option for this)
