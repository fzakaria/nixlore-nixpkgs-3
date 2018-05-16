From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] systemd.network: module fixes
Date: Wed, 16 May 2018 09:21:32 +0000
Message-ID: <40573.rc188557875@nixpkgs.nixlore.dev>
In-Reply-To: <40573.rc188516491@nixpkgs.nixlore.dev>
References: <40573@nixpkgs.nixlore.dev> <40573.rc188516491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40573#discussion_r188557875
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -484,6 +484,16 @@ let
>        '';
>      };
>  
> +    vrf = mkOption {

This PR is WIP and only contains code for the `.network` files currently.

Adding a `Kind=vrf` netdev via `systemd.network.netdevs.<name>.vrfConfig` is currently missing, as I wanted to get some comments early in the run.

You can replicate the same via `systemd.network.netdevs.<name>.extraConfig` for now.
