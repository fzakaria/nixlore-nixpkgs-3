From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: use xsession from nix-profile
Date: Tue, 22 Jan 2019 00:12:16 +0000
Message-ID: <54283.rc249607156@nixpkgs.nixlore.dev>
In-Reply-To: <54283.rc249143694@nixpkgs.nixlore.dev>
References: <54283@nixpkgs.nixlore.dev> <54283.rc249143694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54283#discussion_r249607156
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

Hmm, @lheckemann do you have an example of how to accomplish this in the xsession script? Based on the
https://github.com/NixOS/nixpkgs/blob/4889643c527b2efce1174b839250771bd8e62dbc/nixos/modules/services/x11/display-managers/default.nix#L115-L121
below I understand that the desired session is passed as an argument to the `xsession-wrapper` script and I don't see this argument being stored in an exported variable. It would be great if it was possible since I then could make Home Manager work with other session types without the user having to mess around with the HM `xsession.scriptPath` option.
