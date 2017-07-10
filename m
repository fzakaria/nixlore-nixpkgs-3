From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: complete remake of postfix service
Date: Mon, 10 Jul 2017 09:12:53 +0000
Message-ID: <27276.rc126370072@nixpkgs.nixlore.dev>
In-Reply-To: <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
References: <27276@nixpkgs.nixlore.dev> <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27276#discussion_r126370072
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -25,149 +26,275 @@ let
> [...]
> -      smtpd_tls_CAfile = ${cfg.sslCACert}
> -      smtpd_tls_cert_file = ${cfg.sslCert}
> -      smtpd_tls_key_file = ${cfg.sslKey}
> +      wakeup = mkOption {
> +        type = types.int;
> +        example = 60;
> +        description = ''
> +          Automatically wake up the service after the specified number of

I would expect a service to continuously "serve", but this doesn't. Why not?
