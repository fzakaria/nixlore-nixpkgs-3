From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: apply .link even when networkd is disabled
Date: Thu, 12 Mar 2020 11:03:58 +0000
Message-ID: <82310.rc391546471@nixpkgs.nixlore.dev>
In-Reply-To: <82310.patch.36ef112a4770@nixpkgs.nixlore.dev>
References: <82310@nixpkgs.nixlore.dev> <82310.patch.36ef112a4770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82310#discussion_r391546471
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1045,44 +1053,49 @@ in
>  
>    };
>  
> -  config = mkIf config.systemd.network.enable {
> +  config = mkMerge [
> +    # .link units are honored by udev, no matter if systemd-networkd is enabled or not.
> +    {
> +      systemd.network.units = mapAttrs' (n: v: nameValuePair "${n}.link" (linkToUnit n v)) cfg.links;

This has the implication of always renaming, reconfiguring, twiddling with, … interfaces even if the user doesn't care about networkd? 

This should/can be the default but we must at least provide a way to opt-out of this.

It might be the way udev wants to handle interface renaming but it might also lead to very unfortunate hard to debug behavior. It is certainly not expected if you are intimately familiar with both systemd and/or udev.
