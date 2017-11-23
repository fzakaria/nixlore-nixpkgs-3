From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: complete remake of postfix service
Date: Thu, 23 Nov 2017 12:24:24 +0000
Message-ID: <27276.rc152788270@nixpkgs.nixlore.dev>
In-Reply-To: <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
References: <27276@nixpkgs.nixlore.dev> <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27276#discussion_r152788270
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -25,149 +26,275 @@ let
> [...]
> +  // optionalAttrs (cfg.sslCert != "") {
> +    smtp_tls_CAfile = cfg.sslCACert;
> +    smtp_tls_cert_file = cfg.sslCert;
> +    smtp_tls_key_file = cfg.sslKey;
> +
> +    smtp_use_tls = true;
> +
> +    smtpd_tls_CAfile = cfg.sslCACert;

@qknight this looks like the three `smtp_tls` statements and `smtp_use_tls` were unwittingly duplicated, were they?
