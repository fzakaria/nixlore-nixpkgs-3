From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sub-store: init; nixosTests.sub-store: init
Date: Sun, 04 Jan 2026 12:51:33 +0000
Message-ID: <476275.rc2659643633@nixpkgs.nixlore.dev>
In-Reply-To: <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
References: <476275@nixpkgs.nixlore.dev> <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476275#discussion_r2659643633
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260104125133.BrPrphOSrvukSoYwdSr-ZyKUA00v7A96-duhaNVW5Sk@z>

> diff --git a/nixos/modules/services/web-apps/sub-store.nix b/nixos/modules/services/web-apps/sub-store.nix
> @@ -0,0 +1,144 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.sub-store = {
> +      description = "Sub-Store Service";
> +      after = [ "network.target" ];
> +      requires = [ "network.target" ];

Not really sure, but https://systemd.io/NETWORK_ONLINE/ says:
> Services using the network should hence simply place an `After=network.target` stanza in their unit files, without `Wants=network.target` or `Requires=network.target`.

```suggestion
```
