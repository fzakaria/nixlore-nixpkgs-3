From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing-relay module: init
Date: Sat, 17 Nov 2018 14:13:02 +0000
Message-ID: <50499.rc234409737@nixpkgs.nixlore.dev>
In-Reply-To: <50499.patch.08f24cadaa65@nixpkgs.nixlore.dev>
References: <50499@nixpkgs.nixlore.dev> <50499.patch.08f24cadaa65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50499#discussion_r234409737
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  relayOptions = [
> +    "--keys=${dataDirectory}"
> +    "--listen=${cfg.listenAddress}:${toString cfg.port}"
> +    "--status-srv=${cfg.statusListenAddress}:${toString cfg.statusPort}"
> +    "--provided-by=${escapeShellArg cfg.providedBy}"
> +    (optionalString (cfg.pools != null) "--pools=${escapeShellArg (concatStringsSep "," cfg.pools)}")
> +    (optionalString (cfg.globalRateBps != null) "--global-rate=${toString cfg.globalRateBps}")

I think
```nix
[
  "--keys=${dataDirectory}"
  # ...
]
++ optional (cfg.pools != null) "--pools=${escapeShellArg (concatStringsSep "," cfg.pools)}"
++ /* ... */
```

would be cleaner. This way `relayOptions` doesn't contain empty strings if the conditions are false.
