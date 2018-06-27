From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Don't run graphical installer ISOs as root
Date: Wed, 27 Jun 2018 04:19:03 +0000
Message-ID: <42610.rc198362708@nixpkgs.nixlore.dev>
In-Reply-To: <42610.rc198336159@nixpkgs.nixlore.dev>
References: <42610@nixpkgs.nixlore.dev> <42610.rc198336159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42610#discussion_r198362708
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -0,0 +1,99 @@
> [...]
> +    });
> +  '';
> +
> +  services.xserver = {
> +    enable = true;
> +
> +    # Don't start the X server by default.
> +    autorun = mkForce false;

> I think we should add another boot entry so you can still choose not to start the graphical environment, at the same time we make the one that autostarts the graphical environment the default.

Why would that be needed? I don't see the graphical env ever being not functional, and you can always just start it and switch to a tty if needed. If someone wanted to not have a graphical env they would use the other iso...

Yeah a discussion for another PR. :+1:
