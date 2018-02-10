From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freeradius : init - Added freeradius service
Date: Sat, 10 Feb 2018 09:01:34 +0000
Message-ID: <34587.rc167393668@nixpkgs.nixlore.dev>
In-Reply-To: <34587.rc167310278@nixpkgs.nixlore.dev>
References: <34587@nixpkgs.nixlore.dev> <34587.rc167310278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34587#discussion_r167393668
X-GitHub-Login: netixx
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

Done.

I moved the `freeradius` name to the config section (not sure if that's where it should go). And I tested it in my setup.
