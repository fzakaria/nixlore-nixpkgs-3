From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Sat, 18 Feb 2017 16:04:37 +0000
Message-ID: <17106.rc101895986@nixpkgs.nixlore.dev>
In-Reply-To: <17106.r22640345@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev> <17106.r22640345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#discussion_r101895986
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs-server.nix b/nixos/modules/services/network-filesystems/openafs-server.nix
> @@ -0,0 +1,119 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;
> +let
> +  cfg = config.services.openafsServer;
> +  openafsPkgs = config.services.openafsServer.openafsPkgs;
> +  netInfo = if (cfg.advertisedAddresses != []) then

The construction of `netInfo` reads poorly for me, can it be restructured somewhat?
It seems it'll produce either an empty string or a derivation, which is irregular.
