From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: use xsession from nix-profile
Date: Tue, 22 Jan 2019 23:12:59 +0000
Message-ID: <54283.rc249998241@nixpkgs.nixlore.dev>
In-Reply-To: <54283.rc249143694@nixpkgs.nixlore.dev>
References: <54283@nixpkgs.nixlore.dev> <54283.rc249143694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54283#discussion_r249998241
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

For me it seems to just show the name of the session, not the script path:
```console
$ echo $DESKTOP_SESSION 
home-manager
```
I also did a little survey in \#nixos and ottidmes and clever said their `$DESKTOP_SESSION` is set to `xfce+bspwm` and `xfce`, respectively.

At least on my system I don't see any environment variable pointing to the session script.
