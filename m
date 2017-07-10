From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: complete remake of postfix service
Date: Mon, 10 Jul 2017 09:29:31 +0000
Message-ID: <27276.rc126373550@nixpkgs.nixlore.dev>
In-Reply-To: <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
References: <27276@nixpkgs.nixlore.dev> <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27276#discussion_r126373550
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -199,27 +327,29 @@ in
> [...]
> -                    "smtpd_client_restrictions" = "permit_sasl_authenticated,reject";
> -                    "milter_macro_daemon_name" = "ORIGINATING";
> -                  };
> +        default = {
> +          smtpd_tls_security_level = "encrypt";
> +          smtpd_sasl_auth_enable = "yes";
> +          smtpd_client_restrictions = "permit_sasl_authenticated,reject";
> +          milter_macro_daemon_name = "ORIGINATING";

Some comment explaining what this does would be useful in the code.
