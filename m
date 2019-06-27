From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: Add rc-manager option
Date: Thu, 27 Jun 2019 15:21:48 +0000
Message-ID: <61949.rc298233979@nixpkgs.nixlore.dev>
In-Reply-To: <61949.rc287434094@nixpkgs.nixlore.dev>
References: <61949@nixpkgs.nixlore.dev> <61949.rc287434094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61949#discussion_r298233979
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

NetworkManager runs resolvconf only if configured to do so via `rc-manager = "resolvconf"`, which is why the condition is needed - it makes sure that if NetworkManager is enabled, resolvconf is only run here if NetworkManager is configured to use resolvconf.
