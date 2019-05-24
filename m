From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: Add rc-manager option
Date: Fri, 24 May 2019 21:33:17 +0000
Message-ID: <61949.rc287520940@nixpkgs.nixlore.dev>
In-Reply-To: <61949.rc287434094@nixpkgs.nixlore.dev>
References: <61949@nixpkgs.nixlore.dev> <61949.rc287434094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61949#discussion_r287520940
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -309,8 +309,11 @@ in
> [...]
>  
> -        # Make sure resolv.conf is up to date if not managed manually or by systemd
> -        ${optionalString (!config.environment.etc?"resolv.conf") ''
> +        # Make sure resolv.conf is up to date if not managed manually, by systemd or
> +        # by NetworkManager
> +        ${optionalString (!config.environment.etc?"resolv.conf" &&
> +                          cfg.networkmanager.enable ->
> +                            cfg.networkmanager.rc-manager == "resolvconf") ''

My bad, I had the precedence messed up there. It's supposed to check that there's no "resolv.conf"-attribute in etc and that, if networkmanager is enabled, rc-manager is set to "resolvconf".
