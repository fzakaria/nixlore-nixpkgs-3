From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot2: added ssl_dh using security.dhparams
Date: Thu, 26 Apr 2018 14:25:43 +0000
Message-ID: <39507.rc184408919@nixpkgs.nixlore.dev>
In-Reply-To: <39507.patch.1a1dc797a7c9@nixpkgs.nixlore.dev>
References: <39507@nixpkgs.nixlore.dev> <39507.patch.1a1dc797a7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39507#discussion_r184408919
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -25,6 +25,7 @@ let
>        ssl_cert = <${cfg.sslServerCert}
>        ssl_key = <${cfg.sslServerKey}
>        ${optionalString (!(isNull cfg.sslCACert)) ("ssl_ca = <" + cfg.sslCACert)}
> +      ssl_dh = </var/lib/dhparams/dovecot2.pem

Should use `${config.security.dhparams.path}` instead of `/var/lib/dhparams` here, in order to be resilient to change ;)
