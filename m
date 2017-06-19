From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: allow use of ports < 1024
Date: Mon, 19 Jun 2017 17:58:10 +0000
Message-ID: <26632.rc122779027@nixpkgs.nixlore.dev>
In-Reply-To: <26632.patch.c9fdf3f4db3f@nixpkgs.nixlore.dev>
References: <26632@nixpkgs.nixlore.dev> <26632.patch.c9fdf3f4db3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26632#discussion_r122779027
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
> @@ -320,6 +320,11 @@ in {
>          RuntimeDirectory = "turnserver";
>          User = "turnserver";
>          Group = "turnserver";
> +		AmbientCapabilities =
> +          mkIf (
> +            cfg.listening-port < 1024 || cfg.alt-listening-port < 1024
> +            || cfg.tls-listening-port < 1024 || cfg.alt-tls-listening-port < 1024

Shouldn't this check `cfg.min-port` too?
