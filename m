From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos system-activation: support activation scripts run in a user context
Date: Fri, 05 Oct 2018 17:02:55 +0000
Message-ID: <47898.rc223076398@nixpkgs.nixlore.dev>
In-Reply-To: <47898.patch.c8b3a26aec03@nixpkgs.nixlore.dev>
References: <47898@nixpkgs.nixlore.dev> <47898.patch.c8b3a26aec03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47898#discussion_r223076398
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -225,11 +225,8 @@ in
> [...]
>  
> -      # Update the start menu for each user that has `isNormalUser` set.
> -      system.activationScripts.plasmaSetup = stringAfter [ "users" "groups" ]
> -        (concatStringsSep "\n"
> -          (mapAttrsToList (name: value: "${pkgs.su}/bin/su ${name} -c ${pkgs.libsForQt5.kservice}/bin/kbuildsycoca5")
> -            (filterAttrs (n: v: v.isNormalUser) config.users.users)));
> +      # Update the start menu for each user that is currently logged in
> +      system.userActivationScripts.plasmaSetup = "${pkgs.libsForQt5.kservice}/bin/kbuildsycoca5";

Why use a user-activation script instead of just creating a user systemd unit?
