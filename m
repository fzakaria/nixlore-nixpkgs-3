From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot2: added ssl_dh using security.dhparams
Date: Mon, 30 Apr 2018 13:02:35 +0000
Message-ID: <39507.rc184979918@nixpkgs.nixlore.dev>
In-Reply-To: <39507.rc184409893@nixpkgs.nixlore.dev>
References: <39507@nixpkgs.nixlore.dev> <39507.rc184409893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39507#discussion_r184979918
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

Oh indeed, I was mostly thinking about the parenthesis-around-a-single-argument point :)
