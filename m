From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nslcd: restart when nslcd.conf changes and let pwdutils tools use libnss_ldap.so
Date: Wed, 09 Jan 2019 11:50:05 +0000
Message-ID: <46792.rc246353930@nixpkgs.nixlore.dev>
In-Reply-To: <46792.rc246351454@nixpkgs.nixlore.dev>
References: <46792@nixpkgs.nixlore.dev> <46792.rc246351454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46792#discussion_r246353930
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ldap.nix b/nixos/tests/ldap.nix
> @@ -61,28 +54,237 @@ in
> [...]
> -          suffix ${dbSuffix}
> -          rootdn ${dbAdminDn}
> -          rootpw ${dbAdminPwd}
> -          directory ${dbPath}
> -        '';
> +        systemd.services.openldap = {
> +          preStart = ''
> +              set -e

cc @Mic92
