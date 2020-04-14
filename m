From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/unit: update service configuration and update unit to 1.17
Date: Tue, 14 Apr 2020 14:13:45 +0000
Message-ID: <85225.rc408169452@nixpkgs.nixlore.dev>
In-Reply-To: <85225.patch.cfad151ac562@nixpkgs.nixlore.dev>
References: <85225@nixpkgs.nixlore.dev> <85225.patch.cfad151ac562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85225#discussion_r408169452
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -89,33 +89,39 @@ in {
> [...]
>          NoNewPrivileges = true;
>          # Sandboxing
> -        ProtectSystem = "full";
> +        ProtectSystem = "strict";
>          ProtectHome = true;
>          RuntimeDirectory = "unit";
>          RuntimeDirectoryMode = "0750";
> +        ReadWritePaths = [ "${cfg.stateDir}" "${cfg.logDir}" ];

```suggestion
        ReadWritePaths = [ cfg.stateDir cfg.logDir ];
```
