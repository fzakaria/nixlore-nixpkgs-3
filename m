From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add option to power up bluetooth controller
Date: Sun, 12 Feb 2017 14:33:42 +0000
Message-ID: <22685.rc100693796@nixpkgs.nixlore.dev>
In-Reply-To: <22685.rc100686316@nixpkgs.nixlore.dev>
References: <22685@nixpkgs.nixlore.dev> <22685.rc100686316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22685#discussion_r100693796
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -28,18 +31,25 @@ in
> [...]
> +        aliases  = [ "dbus-org.bluez.service" ];
> +      };
>  
> -    systemd.services.bluetooth = {
> -      wantedBy = [ "bluetooth.target" ];
> -      aliases = [ "dbus-org.bluez.service" ];
> +      systemd-udevd.serviceConfig.RestrictAddressFamilies =
> +        "AF_UNIX AF_NETLINK AF_INET AF_INET6 AF_BLUETOOTH";

Yes, this works as well.
