From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: init
Date: Sat, 29 Feb 2020 03:58:57 +0000
Message-ID: <81327.rc385998536@nixpkgs.nixlore.dev>
In-Reply-To: <81327.patch.e0e4d591cc4e@nixpkgs.nixlore.dev>
References: <81327@nixpkgs.nixlore.dev> <81327.patch.e0e4d591cc4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81327#discussion_r385998536
X-GitHub-Login: worldofpeace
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

Where is socket activated dbus declared?
