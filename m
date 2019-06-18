From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: Add rc-manager option
Date: Tue, 18 Jun 2019 14:55:26 +0000
Message-ID: <61949.rc294868658@nixpkgs.nixlore.dev>
In-Reply-To: <61949.rc287434094@nixpkgs.nixlore.dev>
References: <61949@nixpkgs.nixlore.dev> <61949.rc287434094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61949#discussion_r294868658
X-GitHub-Login: tobiasBora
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

I'm also curious, i don't know much about network manager, but after reading the doc it seems that network manager is supposed to run itself the resolvconf program, so I'm not sure why we run here resolvconf. I would have written instead just `config.environment.etc?"resolv.conf" && !cfg.networkmanager.enable`. Did I missed something? Otherwise, thanks for this PR, it solves the problem of no internet after each rebuild!
