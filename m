From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: use xsession from nix-profile
Date: Fri, 18 Jan 2019 21:44:08 +0000
Message-ID: <54283.rc249194710@nixpkgs.nixlore.dev>
In-Reply-To: <54283.patch.4889643c527b@nixpkgs.nixlore.dev>
References: <54283@nixpkgs.nixlore.dev> <54283.patch.4889643c527b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54283#discussion_r249194710
X-GitHub-Login: infinisil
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
> +      test -x ~/.xsession && exec ~/.xsession

I'd rather have the style stay the same, so to keep the `if`, as it's done in the rest of the file
