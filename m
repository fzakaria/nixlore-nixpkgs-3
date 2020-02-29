From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: init
Date: Sat, 29 Feb 2020 03:57:02 +0000
Message-ID: <81327.rc385998394@nixpkgs.nixlore.dev>
In-Reply-To: <81327.patch.e0e4d591cc4e@nixpkgs.nixlore.dev>
References: <81327@nixpkgs.nixlore.dev> <81327.patch.e0e4d591cc4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81327#discussion_r385998394
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
> @@ -0,0 +1,100 @@
> [...]
> +    # cage wiki at
> +    # https://github.com/Hjdskes/cage/wiki/Starting-Cage-on-boot-with-systemd.
> +    systemd.services."cage-tty1" = {
> +      enable = true;
> +      after = [
> +        "systemd-user-sessions.service"
> +        "plymouth-start.service"
> +        "plymouth-quit.service"

I had to slightly change these, as the plymouth unit files are named a bit different on NixOS - that config seemed have worked with plymouth on my system, I'm not sure if it's 100% correct.

cc @hedning @worldofpeace
