From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:25 +0000
Message-ID: <543514.rc4735857430@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857430
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065625.DOvsEFANXaKwhlSsSpBiCgEvoNu0rXxvTmFbC_Sx5bM@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,398 @@
> [...]
> +        message = "services.openlist.stateDir must be a path under /var/lib/ (systemd StateDirectory only supports relative names below /var/lib).";
> +      }
> +    ];
> +
> +    services.openlist.settings = {
> +      force = lib.mkDefault false;
> +      temp_dir = lib.mkDefault "/tmp";
> +    };

`force = lib.mkDefault false;` overrides the option's documented `default = true;` (since `mkDefault` has higher priority than option `default`). Once tls credentials are wired via `config.json`, we can drop this block and declare `temp_dir` directly inside `settings` instead.

```suggestion
```
