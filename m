From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: use xsession from nix-profile
Date: Wed, 23 Jan 2019 07:34:16 +0000
Message-ID: <54283.rc250080171@nixpkgs.nixlore.dev>
In-Reply-To: <54283.rc249143694@nixpkgs.nixlore.dev>
References: <54283@nixpkgs.nixlore.dev> <54283.rc249143694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54283#discussion_r250080171
X-GitHub-Login: lheckemann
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

Maybe that's only for xterm then… I get `/nix/store/qjhks5jpwwaq72pfrr5ghvb59nvm5h11-desktops/share/xsessions/xterm` because I didn't set up anything else since I use .xsession.
