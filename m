From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: use xsession from nix-profile
Date: Sat, 19 Jan 2019 20:10:04 +0000
Message-ID: <54283.rc249256046@nixpkgs.nixlore.dev>
In-Reply-To: <54283.rc249143694@nixpkgs.nixlore.dev>
References: <54283@nixpkgs.nixlore.dev> <54283.rc249143694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54283#discussion_r249256046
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

>Right now, if you have an xsession script then you can never select an alternative session in the DM, which is quite limiting.

I think it's the other way round — not using the xsession script in all cases would be more limiting! The xsession script can pass on to the desired session based on the relevant environment variable (I forget which one that is…), allowing users to set environment variables for their session for instance. EDIT: There's also .xprofile…
As for using $PATH, sure.
