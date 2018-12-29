From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nslcd: restart when nslcd.conf changes and let pwdutils tools use libnss_ldap.so
Date: Sat, 29 Dec 2018 23:17:34 +0000
Message-ID: <46792.rc244518254@nixpkgs.nixlore.dev>
In-Reply-To: <46792.patch.7c7ab21b989b@nixpkgs.nixlore.dev>
References: <46792@nixpkgs.nixlore.dev> <46792.patch.7c7ab21b989b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46792#discussion_r244518254
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
> @@ -242,6 +245,7 @@ in
>            ''}
>          '';
>  
> +        restartTriggers = [ nslcdConfig.source ];

We should add a comment here that we need to put the config file in `/etc/` above and "watch for it" here, as it's not possible to specify another `nslcd` config file path.
