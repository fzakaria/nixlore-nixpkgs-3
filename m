From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentracker: init module
Date: Mon, 03 Oct 2016 09:23:56 +0000
Message-ID: <19176.rc81516122@nixpkgs.nixlore.dev>
In-Reply-To: <19176.rc81480371@nixpkgs.nixlore.dev>
References: <19176@nixpkgs.nixlore.dev> <19176.rc81480371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19176#discussion_r81516122
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/opentracker.nix b/nixos/modules/services/torrent/opentracker.nix
> @@ -0,0 +1,73 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +let
> +  cfg = config.services.opentracker;
> +
> +  out = {

You are right, this pattern is not as widespread in nixpkgs as i have in mind. i will change it to match the general pattern. But generally this implementation gives a better overview about the Options and Implementation which are needed both for every nixos module at the very top of the file
