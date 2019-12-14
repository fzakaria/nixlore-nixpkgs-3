From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Sat, 14 Dec 2019 21:17:15 +0000
Message-ID: <56255.rc357939059@nixpkgs.nixlore.dev>
In-Reply-To: <56255.rc357703332@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.rc357703332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r357939059
X-GitHub-Login: flokli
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

The error message is coming from nginx failing to call `setrlimit` when creating worker processes - see [ngx_worker_process_init](https://github.com/nginx/nginx/blob/4bf4650f2f10f7bbacfe7a33da744f18951d416d/src/os/unix/ngx_process_cycle.c#L810)

Adding `AmbientCapabilities = [ "CAP_SYS_RESOURCE" ];` would probably the better way to fix this.
