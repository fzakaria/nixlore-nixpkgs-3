From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update rspamd
Date: Thu, 27 Sep 2018 13:32:18 +0000
Message-ID: <40434.rc220923648@nixpkgs.nixlore.dev>
In-Reply-To: <40434.rc220917597@nixpkgs.nixlore.dev>
References: <40434@nixpkgs.nixlore.dev> <40434.rc220917597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40434#discussion_r220923648
X-GitHub-Login: griff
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

No but if you want rspamd to also scan mails from command line you need this. And if you use the DKIM module in rspamd to also add DKIM signatures you want rspamd to also be called for command line mails.
