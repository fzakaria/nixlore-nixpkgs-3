From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Tue, 01 Dec 2026 12:58:41 +0000
Message-ID: <543514.rc4754439228@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4754439228
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201125841.Otw4xmbflzShNlYhalQ_PoT0e0MlapJl5fKKqY6Nzqo@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,343 @@
> [...]
> +            ++ cfg.extraFlags
> +          );
> +
> +          Restart = "on-failure";
> +          RestartSec = "10s";
> +
> +          StateDirectory = lib.optional (cfg.stateDir == "/var/lib/openlist") "openlist";
> +          StateDirectoryMode = "0700";

nit: `StateDirectory = "openlist"` already makes `/var/lib/openlist` writable, so `StateDirectoryMode` can be gated on `isDefaultStateDir` (`cfg.stateDir == "/var/lib/openlist"`) and `ReadWritePaths` on line 309 can be gated on `!isDefaultStateDir` (`lib.mkIf (!isDefaultStateDir) [ cfg.stateDir ]`).
