From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Tue, 01 Dec 2026 12:58:41 +0000
Message-ID: <543514.rc4754439210@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4754439210
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201125841.QahNfsUoZGTHui1cF_oxZYcd4aUR30lowIXZIhy0Feg@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,343 @@
> [...]
> +        mv /run/openlist/new "${cfg.stateDir}/config.json"
> +      '';
> +
> +      serviceConfig =
> +        let
> +          needPerm =
> +            (cfg.settings.scheme.http_port != -1 && cfg.settings.scheme.http_port < 1024)
> +            || (cfg.settings.scheme.https_port != -1 && cfg.settings.scheme.https_port < 1024);

`lib.types.port` includes `0`, so `http_port = 0` currently satisfies `!= -1 && < 1024`:
```suggestion
          needPerm =
            (cfg.settings.scheme.http_port > 0 && cfg.settings.scheme.http_port < 1024)
            || (cfg.settings.scheme.https_port > 0 && cfg.settings.scheme.https_port < 1024);
```
