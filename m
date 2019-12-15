From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Sun, 15 Dec 2019 08:21:48 +0000
Message-ID: <56255.rc357961463@nixpkgs.nixlore.dev>
In-Reply-To: <56255.rc357703332@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.rc357703332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r357961463
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -673,23 +694,39 @@ in
> [...]
> +        Group = cfg.group;
> +        # Runtime directory and mode
> +        RuntimeDirectory = "nginx";
> +        RuntimeDirectoryMode = "0750";
> +        # Capabilities
> +        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
> +      } // optionalAttrs (cfg.workerRlimitCore != null) {
> +        LimitCORE = "${cfg.workerRlimitCore}";

Updated, thanks.
