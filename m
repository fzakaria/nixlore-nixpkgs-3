From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Fri, 13 Dec 2019 15:38:40 +0000
Message-ID: <56255.rc357703332@nixpkgs.nixlore.dev>
In-Reply-To: <56255.patch.2a413da57efc@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.patch.2a413da57efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r357703332
X-GitHub-Login: asymmetric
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

This will set this limit for the master, whereas the value is meant to be for each worker.

I don't think we should change the upstream option's semantics.

Therefore, I don't think we need the two new module options - people can just use `extraConfig`.
