From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Sun, 08 Dec 2019 18:03:59 +0000
Message-ID: <75103.rc355203803@nixpkgs.nixlore.dev>
In-Reply-To: <75103.rc355145136@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.rc355145136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r355203803
X-GitHub-Login: sternenseemann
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

Unfortunately, the config file wouldn't parse that way. It is kinda silly though, that this does not work currently, so I'll make a new release where this is optional. We currently have to wait on the new `hackage-packages.nix` anyways...

On the other hand this parameter is actually ignored, if the process isn't started as root.
