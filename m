From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.plasma5: Update start menu with an activationScript
Date: Sun, 08 Jul 2018 02:38:10 +0000
Message-ID: <42910.rc200827796@nixpkgs.nixlore.dev>
In-Reply-To: <42910.rc200825861@nixpkgs.nixlore.dev>
References: <42910@nixpkgs.nixlore.dev> <42910.rc200825861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42910#discussion_r200827796
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -221,6 +221,11 @@ in
>        security.pam.services.sddm.enableKwallet = true;
>        security.pam.services.slim.enableKwallet = true;
>  
> +      # Update the start menu for each user that has `isNormalUser` set.
> +      system.activationScripts.plasmaSetup = stringAfter [ "users" "groups" ]
> +        (concatStringsSep "\n"
> +          (mapAttrsToList (name: value: "${pkgs.su}/bin/su ${name} -c kbuildsycoca5")

> Does this affect users that aren't running kde (which is possible through a custom ~/.xsession file)?

This only applies if ```config.services.xserver.desktopManager.plasma5.enable``` is ```true``` so if somebody sets that and then overrides the environment using ```~/.xsession``` it would run even when KDE isn't active.
