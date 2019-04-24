From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: add generatePrivateKeyFile option + test
Date: Wed, 24 Apr 2019 03:00:42 +0000
Message-ID: <60138.rc277940379@nixpkgs.nixlore.dev>
In-Reply-To: <60138.patch.06c83a14e182@nixpkgs.nixlore.dev>
References: <60138@nixpkgs.nixlore.dev> <60138.patch.06c83a14e182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60138#discussion_r277940379
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -282,7 +333,12 @@ in
>      boot.extraModulePackages = [ kernel.wireguard ];
>      environment.systemPackages = [ pkgs.wireguard-tools ];
>  
> -    systemd.services = mapAttrs' generateUnit cfg.interfaces;
> +    systemd.services = (x: builtins.trace x x) ((mapAttrs' generateSetupServiceUnit cfg.interfaces)

Errant trace.
