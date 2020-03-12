From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: apply .link even when networkd is disabled
Date: Thu, 12 Mar 2020 13:05:50 +0000
Message-ID: <82310.rc391606409@nixpkgs.nixlore.dev>
In-Reply-To: <82310.rc391546471@nixpkgs.nixlore.dev>
References: <82310@nixpkgs.nixlore.dev> <82310.rc391546471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82310#discussion_r391606409
X-GitHub-Login: flokli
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

So the only consumer here (for now) is the `50-zerotier` one - and this was already active, as it was added through `environment.etc."systemd/network/50-zerotier.link"` - just bypassing the (broken) `systemd.network.links` architecture, which this PR is meant to solve.
