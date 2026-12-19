From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Sat, 19 Dec 2026 21:23:25 +0000
Message-ID: <593588.rc4990003698@nixpkgs.nixlore.dev>
In-Reply-To: <593588.patch.e8b768cc4753@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.patch.e8b768cc4753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r4990003698
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219212325.LipK17ePDSI6PFfHiBY8LDRQ0H4V4TkKz30lz_FMu1Q@z>

> diff --git a/nixos/modules/services/misc/cleanuparr.nix b/nixos/modules/services/misc/cleanuparr.nix
> @@ -0,0 +1,308 @@
> [...]
> +          Restart = "on-failure";
> +
> +          # Hardening
> +          NoNewPrivileges = true;
> +          PrivateTmp = true;
> +          ProtectSystem = "strict";
> +          ProtectHome = true;
> +          ReadWritePaths = [ cfg.dataDir ] ++ lib.optional (cfg.logsDir != null) cfg.logsDir;

Why not `LogsDirectory = "cleanuparr";` https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory= to let systemd manage the access
