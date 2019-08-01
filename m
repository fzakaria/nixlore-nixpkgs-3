From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Thu, 01 Aug 2019 16:18:41 +0000
Message-ID: <65397.rc309783754@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r309783754
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +
> +        ${pkg}/bin/sympa.pl --health_check
> +      '';
> +    };
> +    systemd.services.sympa-archive = {
> +      description = "Sympa mailing list manager (archiving)";
> +      bindsTo = [ "sympa.service" ];
> +      restartTriggers = [ mainConfig cfg.database.passwordFile ];

Should be able to remove these `restartTriggers` too for the same reason
