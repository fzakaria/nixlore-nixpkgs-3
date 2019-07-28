From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Sun, 28 Jul 2019 17:33:13 +0000
Message-ID: <65397.rc308010774@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r308010774
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,536 @@
> [...]
> +          type = types.nullOr types.port;
> +          default = null;
> +          description = "Database port.";
> +        };
> +
> +        name = mkOption {
> +          type = types.str;
> +          default = if cfg.database.type == "SQLite" then "${dataDir}/sympa.sqlite" else "sympa";

If you have code in `default`, please also supply a `defaultText` so it's properly represented in the option index and the man page
