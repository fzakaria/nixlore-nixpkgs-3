From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gnome3-flashback: init
Date: Wed, 06 Nov 2019 20:31:22 +0000
Message-ID: <71212.rc343312510@nixpkgs.nixlore.dev>
In-Reply-To: <71212.rc336733684@nixpkgs.nixlore.dev>
References: <71212@nixpkgs.nixlore.dev> <71212.rc336733684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71212#discussion_r343312510
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome3/flashback.nix b/nixos/tests/gnome3/flashback.nix
> @@ -0,0 +1,95 @@
> [...]
> +let
> +
> +  baseConfig = {
> +    imports = [ ../common/user-account.nix ];
> +
> +    services.xserver.enable = true;
> +
> +    services.xserver.displayManager.gdm.enable = false;

@hedning You're actually correct, setting xserver `default` will have no effects on gdm.
So we do need to set it with accountsservice over dbus.
