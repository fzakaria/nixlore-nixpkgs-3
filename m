From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Sun, 28 Jul 2019 17:29:48 +0000
Message-ID: <65397.rc308010677@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r308010677
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,536 @@
> [...]
> +    db_name ${cfg.database.name}
> +    ${optionalString (cfg.database.host != null) "db_host ${cfg.database.host}"}
> +    ${optionalString (cfg.database.port != null) "db_port ${cfg.database.port}"}
> +    ${optionalString (cfg.database.user != null) "db_user ${cfg.database.user}"}
> +    db_passwd #dbpass#
> +
> +    ${optionalString (cfg.mta.type == "postfix") ''
> +      sendmail         /run/wrappers/bin/sendmail

Probably set the `sendmail` directive always, because it's also the same path for other MTAs iirc
