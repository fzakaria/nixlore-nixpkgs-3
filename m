From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update rspamd
Date: Thu, 27 Sep 2018 13:14:47 +0000
Message-ID: <40434.rc220917597@nixpkgs.nixlore.dev>
In-Reply-To: <40434.patch.87957763d11a@nixpkgs.nixlore.dev>
References: <40434@nixpkgs.nixlore.dev> <40434.patch.87957763d11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40434#discussion_r220917597
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -294,20 +319,44 @@ in
> [...]
> +      overrides."logging.inc" = mkDefault ''
> +        type = "syslog";
> +      '';
> +    };
> +
> +    services.postfix.extraConfig = mkIf cfg.postfix.enable ''
> +      smtpd_milters = unix:private/rspamd
> +      non_smtpd_milters = $smtpd_milters

The official documentation does not mention this: https://rspamd.com/doc/integration.html
