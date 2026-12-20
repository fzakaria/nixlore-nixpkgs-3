From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Sun, 20 Dec 2026 14:24:46 +0000
Message-ID: <593588.rc4993393736@nixpkgs.nixlore.dev>
In-Reply-To: <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r4993393736
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220142446.rbkdQjSfdtKSvY4zkbkPD1IF7GI4rx1yCe-HEF6vAao@z>

> diff --git a/nixos/modules/services/misc/cleanuparr.nix b/nixos/modules/services/misc/cleanuparr.nix
> @@ -0,0 +1,294 @@
> [...]
> +
> +      environment =
> +        lib.mapAttrs (_: toString) (lib.filterAttrs (_: v: v != null) cfg.settings)
> +        // {
> +          CLEANUPARR_CONFIG_PATH = cfg.dataDir;
> +          CLEANUPARR_LOGS_PATH = "/var/log/cleanuparr";
> +        }
> +        // lib.optionalAttrs pgLocal {

As a matter of ordering we should always apply the users’s `settings` last so that they take precedence.
