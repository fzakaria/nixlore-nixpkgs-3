From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Mon, 21 Dec 2026 15:11:24 +0000
Message-ID: <593588.rc5003293725@nixpkgs.nixlore.dev>
In-Reply-To: <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r5003293725
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221151124.btifn8C2ANa9aejGE5ApW3z0qp0M6FVkVACVu3aIFNo@z>

> diff --git a/nixos/modules/services/misc/cleanuparr.nix b/nixos/modules/services/misc/cleanuparr.nix
> @@ -0,0 +1,293 @@
> [...]
> +
> +        NoNewPrivileges = true;
> +        PrivateTmp = true;
> +        ProtectSystem = "strict";
> +        ProtectHome = true;
> +        ReadWritePaths = [
> +          cfg.settings.CLEANUPARR_CONFIG_PATH
> +          cfg.settings.CLEANUPARR_LOGS_PATH

not really necessary in the default case but I guess it doesn't hurt either
