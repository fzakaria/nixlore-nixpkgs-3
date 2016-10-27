From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cjdns module enhancments
Date: Thu, 27 Oct 2016 10:00:57 +0000
Message-ID: <19875.rc85304863@nixpkgs.nixlore.dev>
In-Reply-To: <19875.patch.8180922d236c@nixpkgs.nixlore.dev>
References: <19875@nixpkgs.nixlore.dev> <19875.patch.8180922d236c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19875#discussion_r85304863
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
> @@ -229,7 +229,7 @@ in
>          fi
> 
>          if [ -z "$CJDNS_ADMIN_PASSWORD" ]; then
> -            echo "CJDNS_ADMIN_PASSWORD=$(${pkgs.coreutils}/bin/head -c 96 /dev/urandom | ${pkgs.coreutils}/bin/tr -dc A-Za-z0-9)" \
> +            echo "CJDNS_ADMIN_PASSWORD=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 96)" \

I would apply `umask` globally in the script, just to be sure.
