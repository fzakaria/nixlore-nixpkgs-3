From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot2: added ssl_dh using security.dhparams
Date: Thu, 26 Apr 2018 14:28:23 +0000
Message-ID: <39507.rc184409893@nixpkgs.nixlore.dev>
In-Reply-To: <39507.patch.1a1dc797a7c9@nixpkgs.nixlore.dev>
References: <39507@nixpkgs.nixlore.dev> <39507.patch.1a1dc797a7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39507#discussion_r184409893
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -297,10 +298,15 @@ in
>  
>  
>    config = mkIf cfg.enable {
> -
>      security.pam.services.dovecot2 = mkIf cfg.enablePAM {};
>  
> -    services.dovecot2.protocols =
> +    security.dhparams = mkIf (! isNull(cfg.sslServerCert)) {

Just a presentation note, wouldn't the usual style in nixpkgs be `! isNull cfg.sslServerCert` here?
