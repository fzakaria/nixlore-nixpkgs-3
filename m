From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.0rc4 -> 0.9.0.post1
Date: Wed, 16 Nov 2016 22:36:26 +0000
Message-ID: <19759.rc88347751@nixpkgs.nixlore.dev>
In-Reply-To: <19759@nixpkgs.nixlore.dev>
References: <19759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19759#discussion_r88347751
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot-master/default.nix b/nixos/modules/services/continuous-integration/buildbot-master/default.nix
> @@ -0,0 +1,243 @@
> +{ config, lib, pkgs, ... }:
> +with lib;
> +
> +let
> +  cfg = config.services.buildbot-master;
> +  configFile = pkgs.writeText "master.cfg" ''
> +
> +from buildbot.plugins import *

There's no need to not indent this, by the way. The double quote thing looks for the smallest amount of leading whitespace and subtracts that from all lines, IIRC.
