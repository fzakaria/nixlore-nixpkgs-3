From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Tue, 12 May 2020 17:13:31 +0000
Message-ID: <85567.rc423899558@nixpkgs.nixlore.dev>
In-Reply-To: <85567.rc423771988@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.rc423771988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r423899558
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -710,6 +718,27 @@ in
> [...]
>          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" "CAP_SYS_RESOURCE" ];
> +        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" "CAP_SYS_RESOURCE" ];
> +        # Security
> +        NoNewPrivileges = true;
> +      } // optionalAttrs cfg.enableSandbox {
> +        # Sandboxing
> +        ProtectSystem = "strict";
> +        ProtectHome = mkDefault true;

Or leave the current variant, or rename `cfg.enableSandbox` to `cfg.enableSandboxStrict`.
