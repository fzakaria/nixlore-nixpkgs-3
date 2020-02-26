From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlp: 1.2.2 -> 1.3.1
Date: Wed, 26 Feb 2020 18:08:34 +0000
Message-ID: <81087.rc384669919@nixpkgs.nixlore.dev>
In-Reply-To: <81087.patch.ee7becd91863@nixpkgs.nixlore.dev>
References: <81087@nixpkgs.nixlore.dev> <81087.patch.ee7becd91863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81087#discussion_r384669919
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
> @@ -45,77 +32,51 @@ in
> [...]
> +      sockets.systemd-rfkill.enable = false;
> +      services.systemd-rfkill.enable = false;
> +
> +      services.tlp = {
> +        # XXX: The service should reload whenever the configuration changes,
> +        # otherwise newly set power options remain inactive until reboot (or
> +        # manual unit restart.)
> +        restartTriggers = [ cfg.extraConfig ];

I don't believe the upstream unit has this, and perhaps it should.
We should confirm that tlp actually needs to restart for configuration changes to be effective?
