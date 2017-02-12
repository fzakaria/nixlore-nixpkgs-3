From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add option to power up bluetooth controller
Date: Sun, 12 Feb 2017 08:37:24 +0000
Message-ID: <22685.rc100686316@nixpkgs.nixlore.dev>
In-Reply-To: <22685.patch.c15fa205b5b5@nixpkgs.nixlore.dev>
References: <22685@nixpkgs.nixlore.dev> <22685.patch.c15fa205b5b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22685#discussion_r100686316
X-GitHub-Login: Mic92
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

I would prefer a service with the correct permissions rather then changing security defaults of udevd. A service can be started from udev using:

```
 ACTION=="add", KERNEL=="hci[0-9]*", ENV{SYSTEMD_WANTS}="bluetooth-power@%k.service"
```

I don't know if `%k` can be used above in the way I did.

```
# bluetooth-power@.service
[Unit]
Description=Bluetooth auto power on
After=bluetooth.service sys-subsystem-bluetooth-devices-%i.device suspend.target

[Service]
Type=oneshot
ExecStart=${pkgs.bluez}/bin/hciconfig %i up

[Install]
WantedBy=suspend.target
```
