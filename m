From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Mon, 11 May 2020 13:17:00 +0000
Message-ID: <85567.rc423031088@nixpkgs.nixlore.dev>
In-Reply-To: <85567.patch.94391fce1d5c@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.patch.94391fce1d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r423031088
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -710,6 +710,26 @@ in
> [...]
> +        PrivateDevices = true;
> +        ProtectHostname = true;
> +        ProtectKernelTunables = true;
> +        ProtectKernelModules = true;
> +        ProtectControlGroups = true;
> +        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = !(builtins.any (mod: mod.allowMemoryWriteExecute) pkgs.nginx.modules);

This allows to provide a default if the module does not has one:

```suggestion
        MemoryDenyWriteExecute = !(builtins.any (mod: (mod.allowMemoryWriteExecute or false)) pkgs.nginx.modules);
```
