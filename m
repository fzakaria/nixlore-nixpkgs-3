From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nslcd: restart when nslcd.conf changes and let pwdutils tools use libnss_ldap.so
Date: Fri, 14 Dec 2018 00:25:12 +0000
Message-ID: <46792.rc241609873@nixpkgs.nixlore.dev>
In-Reply-To: <46792.rc218321485@nixpkgs.nixlore.dev>
References: <46792@nixpkgs.nixlore.dev> <46792.rc218321485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46792#discussion_r241609873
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
> +    environment.sessionVariables.LD_LIBRARY_PATH = [ "${pkgs.nss_pam_ldapd}/lib" ];

enabling changing the ldap password simply via `passwd` seems to be possible, it's described here: https://serverfault.com/a/806504
