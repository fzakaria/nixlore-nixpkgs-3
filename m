From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Fri, 03 May 2019 22:58:51 +0000
Message-ID: <60646.rc280951554@nixpkgs.nixlore.dev>
In-Reply-To: <60646.patch.f9c90eb1f64b@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev> <60646.patch.f9c90eb1f64b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#discussion_r280951554
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -640,14 +635,38 @@ in
> [...]
> +        StateDirectory = [ "${cfg.stateDirName} ${cfg.stateDirName}/logs" ];
> +        StateDirectoryMode = 750;
> +        RuntimeDirectory = "nginx";
> +        RuntimeDirectoryMode = 750;
> +        # Capabilities
> +        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
> +        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
> +        NoNewPrivileges = true;

Technically redundant, because `NoNewPrivileges` is implied by a number of the other options, but maybe it is better to be explicit.
