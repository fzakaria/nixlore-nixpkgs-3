From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freeradius : init - Added freeradius service
Date: Fri, 09 Feb 2018 18:36:16 +0000
Message-ID: <34587.rc167310278@nixpkgs.nixlore.dev>
In-Reply-To: <34587.patch.2a2e885cd0cd@nixpkgs.nixlore.dev>
References: <34587@nixpkgs.nixlore.dev> <34587.patch.2a2e885cd0cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34587#discussion_r167310278
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freeradius.nix b/nixos/modules/services/networking/freeradius.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +with lib;
> +
> +let
> +
> +  cfg = config.services.freeradius;
> +
> +    freeradiusService = cfg: optionalAttrs cfg.enable {

The `optionalAttrs` is not needed because you already guard the config below with `mkIf`. Also, returning the systemd service attrset is nicer than returning `{ freeradius = { ... }; }` because the resulting service name can be chosen more elegantly.
