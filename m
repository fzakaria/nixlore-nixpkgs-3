From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: use xsession from nix-profile
Date: Fri, 18 Jan 2019 20:09:16 +0000
Message-ID: <54283.rc249171456@nixpkgs.nixlore.dev>
In-Reply-To: <54283.rc249143694@nixpkgs.nixlore.dev>
References: <54283@nixpkgs.nixlore.dev> <54283.rc249143694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54283#discussion_r249171456
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -109,9 +109,8 @@ let
>        ${config.systemd.package}/bin/systemctl --user start graphical-session.target
>  
>        # Allow the user to setup a custom session type.
> -      if test -x ~/.xsession; then
> -          exec ~/.xsession
> -      fi
> +      test -x ~/.nix-profile/bin/xsession && exec ~/.nix-profile/bin/xsession

Agreed that more paths should be supported, in particular it should be possible to use `users.users.<name?>.packages` to install this command. Eventually I would like to move Home Manager to install packages through this option when used as a NixOS module.

Personally I don't see much need for the x-session-manager, x-window-manager, and x-terminal-emulator commands in NixOS but the Debian wiki reminded me of something that I've thought of multiple times. Namely, to change the semantics of the xsession script so that it is only used when no specific session was set in the display manager.

Right now, if you have an xsession script then you can never select an alternative session in the DM, which is quite limiting.

I guess this could be done by adding an additional `services.xserver.desktopManager.xsession.enable`, for example. This would also allow the system administrator to disable the possibility for users to have an xsession script at all, if they for some reason would like to do so.
