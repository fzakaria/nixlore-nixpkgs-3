From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: init
Date: Sat, 29 Feb 2020 04:05:11 +0000
Message-ID: <81327.rc385998839@nixpkgs.nixlore.dev>
In-Reply-To: <81327.rc385998536@nixpkgs.nixlore.dev>
References: <81327@nixpkgs.nixlore.dev> <81327.rc385998536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81327#discussion_r385998839
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
> @@ -0,0 +1,100 @@
> [...]
> +    # https://github.com/Hjdskes/cage/wiki/Starting-Cage-on-boot-with-systemd.
> +    systemd.services."cage-tty1" = {
> +      enable = true;
> +      after = [
> +        "systemd-user-sessions.service"
> +        "plymouth-start.service"
> +        "plymouth-quit.service"
> +        "dbus.socket"

It's part of the dbus package:

```
 flokli@xps  ~  systemctl status dbus.socket                                                       ✔  10002  20:04:51 
● dbus.socket - D-Bus System Message Bus Socket
   Loaded: loaded (/nix/store/4mq1yhlsx59p20a1wklm4smp20cqps3d-dbus-1.12.16/etc/systemd/system/dbus.socket; linked; vendor >
   Active: active (running) since Fri 2020-02-28 13:04:27 PST; 7h ago
   Listen: /run/dbus/system_bus_socket (Stream)
   CGroup: /system.slice/dbus.socket

Feb 28 13:04:27 xps.flokli.de systemd[1]: Listening on D-Bus System Message Bus Socket.
```
