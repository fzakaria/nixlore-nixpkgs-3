From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Wed, 06 Nov 2019 19:55:53 +0000
Message-ID: <72889.rc343297447@nixpkgs.nixlore.dev>
In-Reply-To: <72889.patch.0cec061c1e21@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.patch.0cec061c1e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r343297447
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
> @@ -0,0 +1,57 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.services.lorri;
> +  socketUnit = "lorri";
> +  socketPath = "lorri/daemon.socket";
> +in with lib; {

I'd consider this dangerous because the scope of this is way too large. I think it's better to instead use `inherit` to bring only more frequently used attributes from `lib` into the scope.
