From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot2: added ssl_dh using security.dhparams
Date: Thu, 26 Apr 2018 14:28:49 +0000
Message-ID: <39507.rc184410058@nixpkgs.nixlore.dev>
In-Reply-To: <39507.patch.1a1dc797a7c9@nixpkgs.nixlore.dev>
References: <39507@nixpkgs.nixlore.dev> <39507.patch.1a1dc797a7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39507#discussion_r184410058
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -297,10 +298,15 @@ in
> [...]
> -
>      security.pam.services.dovecot2 = mkIf cfg.enablePAM {};
>  
> -    services.dovecot2.protocols =
> +    security.dhparams = mkIf (! isNull(cfg.sslServerCert)) {
> +      enable = true;
> +      params = {
> +        dovecot2 = 4096;

I'm not sure we need to set 4096 bits for dhparams here by default, that's *very* slow to generate and there's not much value in having it so high, 2048 should be enough for most use cases, and 3072 for the paranoid (like me). See for instance https://github.com/certbot/certbot/pull/4973, where Let's Encrypt gives hardcoded 2048-bit DH params (which is way worse in security than what we have in NixOS with the DH params auto-generated, as they aren't used by others)
