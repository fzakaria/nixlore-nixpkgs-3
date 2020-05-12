From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Tue, 12 May 2020 14:19:26 +0000
Message-ID: <85567.rc423771988@nixpkgs.nixlore.dev>
In-Reply-To: <85567.patch.94391fce1d5c@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.patch.94391fce1d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r423771988
X-GitHub-Login: Mic92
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

How about moving `ProtectSystem`, `ProtectHome` and `MemoryDenyWriteExecute` to `enableSandbox` and move other options above the conditional? I think those 3 options  are the controversial ones that could break with peoples setup, where we need more feedback.
