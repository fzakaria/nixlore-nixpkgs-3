From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Tue, 12 May 2020 15:23:25 +0000
Message-ID: <85567.rc423822811@nixpkgs.nixlore.dev>
In-Reply-To: <85567.rc423771988@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.rc423771988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r423822811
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

This variant?
```
        # Security
        NoNewPrivileges = true;
        # Sandboxing
        PrivateTmp = true;
        PrivateDevices = true;
        ProtectHostname = true;
        ProtectKernelTunables = true;
        ProtectKernelModules = true;
        ProtectControlGroups = true;
        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
        LockPersonality = true;
        RestrictRealtime = true;
        RestrictSUIDSGID = true;
        PrivateMounts = true;
        # System Call Filtering
        SystemCallArchitectures = "native";
      } // optionalAttrs cfg.enableSandbox {
        ProtectSystem = "strict";
        ProtectHome = mkDefault true;
        MemoryDenyWriteExecute = !(builtins.any (mod: (mod.allowMemoryWriteExecute or false)) pkgs.nginx.modules);
      };

```
