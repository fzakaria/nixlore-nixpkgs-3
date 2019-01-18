From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: use xsession from nix-profile
Date: Fri, 18 Jan 2019 18:34:32 +0000
Message-ID: <54283.rc249143694@nixpkgs.nixlore.dev>
In-Reply-To: <54283.patch.4889643c527b@nixpkgs.nixlore.dev>
References: <54283@nixpkgs.nixlore.dev> <54283.patch.4889643c527b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54283#discussion_r249143694
X-GitHub-Login: matthewbauer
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

This probably should be documented. In addition, it might be a good idea to reuse a name that other distros use like Debian:

https://wiki.debian.org/Xsession

which uses:

- x-session-manager
- x-window-manager
- x-terminal-emulator

You can also use ```command -v xsession``` to allow any binary in PATH to be used.
