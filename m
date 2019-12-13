From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Fri, 13 Dec 2019 16:05:24 +0000
Message-ID: <56255.rc357716140@nixpkgs.nixlore.dev>
In-Reply-To: <56255.rc357703332@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.rc357703332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r357716140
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

This option need to crrect fix this warning:
`nginx[13580]: 2019/05/30 21:24:22 [alert] 13582#13582: setrlimit(RLIMIT_NOFILE, 102400) failed (1: Operation not permitted)`
Another method - add options 
`AmbientCapabilities = [ "CAP_SYS_RESOURCE" ];`
or
```
LimitCORE = "infinity";
LimitNOFILE = "infinity";
```
