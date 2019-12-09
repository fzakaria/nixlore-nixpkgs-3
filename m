From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Mon, 09 Dec 2019 21:37:23 +0000
Message-ID: <75103.rc355698174@nixpkgs.nixlore.dev>
In-Reply-To: <75103.rc355145136@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.rc355145136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r355698174
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -0,0 +1,87 @@
> [...]
> +let
> +  cfg = config.services.spacecookie;
> +  defaultUser = "spacecookie";
> +  configFile = pkgs.writeText "spacecookie.json" (lib.generators.toJSON {} {
> +    hostname = cfg.hostname;
> +    port = cfg.port;
> +    user = cfg.user;
> +    root = cfg.root;

So we can set some bogus values here, until there's the new release of `spacecookie` in nixpkgs?
