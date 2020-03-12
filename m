From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: apply .link even when networkd is disabled
Date: Thu, 12 Mar 2020 11:21:20 +0000
Message-ID: <82310.rc391554962@nixpkgs.nixlore.dev>
In-Reply-To: <82310.rc391546471@nixpkgs.nixlore.dev>
References: <82310@nixpkgs.nixlore.dev> <82310.rc391546471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82310#discussion_r391554962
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

`.link` files are parsed and acted upon by udev, not networkd. These are separate concepts, but currently the assembly of the `.link` files from `systemd.network.links` was only made if networkd wasn't enabled, which is the bug this PR is fixing.

People had to resort to dropping files in `/etc/systemd/network/*.link` manually, or write other custom udev rules to accomplish the same thing. (For some subsets of what's possible with `.link` files, there's a counterpart in scripted networking, manually shelling out to `ip link set mtu/(mac)address`)

Since some systemd versions, we (and other distros) ship `${pkgs.systemd}/lib/systemd/network/99-default.link` (which sets `MACAddressPolicy=persistent`) - this is also not conditional of networkd being enabled.

So back to the question - we still only rename, reconfigure, twiddle only if the user sets something in `systemd.networkd.links`, so I'd assume all configuration there is intentional - the `99-default.link` comes via another mechanism and is already enabled since systemd 242.
