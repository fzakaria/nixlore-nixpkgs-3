From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 11:33:20 +0000
Message-ID: <21150.rc92796889@nixpkgs.nixlore.dev>
In-Reply-To: <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev> <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#discussion_r92796889
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
> @@ -16,7 +17,7 @@ in {
>      };
>  
>      nixpkgs.config.packageOverrides = pkgs: {
> -      sssd = pkgs.sssd.override { nscdConfig = nscd.confFile; };
> +      sssd = pkgs.sssd.override { nscdConfig = nscdConfig; };

This will keep the problem because `source` points to the changing path. Instead I'd drop `nscdConfig` argument and just hardcode it to `/etc/nscd.conf` in the package.. This way you'd also get rid of an override.
