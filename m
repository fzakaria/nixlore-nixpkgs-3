From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: init
Date: Mon, 02 Mar 2020 21:45:04 +0000
Message-ID: <81327.rc386669222@nixpkgs.nixlore.dev>
In-Reply-To: <81327.rc385998536@nixpkgs.nixlore.dev>
References: <81327@nixpkgs.nixlore.dev> <81327.rc385998536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81327#discussion_r386669222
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

https://github.com/Hjdskes/cage/wiki/Starting-Cage-on-boot-with-systemd mentions

> D-Bus is necessary for contacting logind, which is required.

However, `systemd-logind.service` itself pulls in `dbus.socket` since https://github.com/systemd/systemd/commit/8f9c6fe5ff1d59001aecbf3fbf9ca0ed7ff28ba7, so we can drop it.

I did this, and the test still succeeds.
