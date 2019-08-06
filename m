From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Tue, 06 Aug 2019 00:11:09 +0000
Message-ID: <65397.rc310837974@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc309775063@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc309775063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r310837974
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +        default = null;
> +        description = "Database port.";
> +      };
> +
> +      name = mkOption {
> +        type = str;
> +        default = if cfg.database.type == "SQLite" then "${dataDir}/sympa.sqlite" else "sympa";
> +        defaultText = ''if database.type == "SQLite" then "${dataDir}/sympa.sqlite" else "sympa"'';

Should be no longer the case since `dataDir` is not an option now.
