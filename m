From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos system-activation: support activation scripts run in a user context
Date: Sat, 06 Oct 2018 14:08:37 +0000
Message-ID: <47898.c427576523@nixpkgs.nixlore.dev>
In-Reply-To: <47898@nixpkgs.nixlore.dev>
References: <47898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47898#issuecomment-427576523
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I wonder why have an “activation script” not part of the “activate” script, instead of just having these modules create their own use case specific systemd unit.

> On Oct 6, 2018, at 8:41 AM, Vladimír Čunát <notifications@github.com> wrote:
>
> @vcunat commented on this pull request.
>
> In nixos/modules/services/x11/desktop-managers/plasma5.nix:
>
> > @@ -225,11 +225,8 @@ in
>        security.pam.services.sddm.enableKwallet = true;
>        security.pam.services.slim.enableKwallet = true;
>
> -      # Update the start menu for each user that has `isNormalUser` set.
> -      system.activationScripts.plasmaSetup = stringAfter [ "users" "groups" ]
> -        (concatStringsSep "\n"
> -          (mapAttrsToList (name: value: "${pkgs.su}/bin/su ${name} -c ${pkgs.libsForQt5.kservice}/bin/kbuildsycoca5")
> -            (filterAttrs (n: v: v.isNormalUser) config.users.users)));
> +      # Update the start menu for each user that is currently logged in
> +      system.userActivationScripts.plasmaSetup = "${pkgs.libsForQt5.kservice}/bin/kbuildsycoca5";
> You missed that system.userActivationScripts is implemented via a systemd unit?
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub, or mute the thread.
