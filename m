From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/deepin: use only one module for deepin services
Date: Wed, 24 Apr 2019 13:24:36 +0000
Message-ID: <59943.rc278122399@nixpkgs.nixlore.dev>
In-Reply-To: <59943.patch.78f176158ca8@nixpkgs.nixlore.dev>
References: <59943@nixpkgs.nixlore.dev> <59943.patch.78f176158ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59943#discussion_r278122399
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
> @@ -0,0 +1,101 @@
> [...]
> +      users.users.deepin-daemon = {
> +        description = "Deepin daemon user";
> +        group = "deepin-daemon";
> +        isSystemUser = true;
> +      };
> +
> +      security.pam.services.deepin-auth-keyboard.text = ''
> +        # original at ${pkgs.deepin.dde-daemon}/etc/pam.d/deepin-auth-keyboard

I'm not familiar with pam in general, but I do know that you'll also need to adapt
the config at `share/pam-configs/deepin-auth `.
