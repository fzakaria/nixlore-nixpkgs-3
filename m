From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: apply .link even when networkd is disabled
Date: Thu, 12 Mar 2020 11:45:31 +0000
Message-ID: <82310.rc391566193@nixpkgs.nixlore.dev>
In-Reply-To: <82310.rc391546471@nixpkgs.nixlore.dev>
References: <82310@nixpkgs.nixlore.dev> <82310.rc391546471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82310#discussion_r391566193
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

My fear here is not that the *user* sets something but that we as distro (accidentially) ship new units but arguably that is a bug and should then be fixed upstream...
