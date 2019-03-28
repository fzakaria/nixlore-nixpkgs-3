From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ldap: set proper User= and Group= for nslcd service
Date: Thu, 28 Mar 2019 11:08:13 +0000
Message-ID: <58419.rc269951832@nixpkgs.nixlore.dev>
In-Reply-To: <58419.patch.8817bbefdbe9@nixpkgs.nixlore.dev>
References: <58419@nixpkgs.nixlore.dev> <58419.patch.8817bbefdbe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58419#discussion_r269951832
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
> @@ -220,14 +229,14 @@ in
>  
>    config = mkIf cfg.enable {
>  
> -    environment.etc = if cfg.daemon.enable then [nslcdConfig] else [ldapConfig];
> +    environment.etc = optionals (!cfg.daemon.enable) [ ldapConfig ];

nit: could just use `optional (!cfg.daemon.enable) ldapConfig`
