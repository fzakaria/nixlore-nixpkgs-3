From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nslcd: restart when nslcd.conf changes and let pwdutils tools use libnss_ldap.so
Date: Sat, 29 Dec 2018 23:12:41 +0000
Message-ID: <46792.rc244517981@nixpkgs.nixlore.dev>
In-Reply-To: <46792.rc218994380@nixpkgs.nixlore.dev>
References: <46792@nixpkgs.nixlore.dev> <46792.rc218994380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46792#discussion_r244517981
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
> @@ -214,6 +214,9 @@ in
>        if cfg.daemon.enable then nss_pam_ldapd else nss_ldap
>      );
>  
> +    # Let pwdutils tools query nslcd through lbnss_ldap.so.
> +    environment.sessionVariables.LD_LIBRARY_PATH = config.system.nssModules.path;

So is setting `LD_LIBRARY_PATH` still needed for `nslcd`? If no, please drop that line.
If yes, please do in `systemd.services.nslcd`, but not system-wide.
