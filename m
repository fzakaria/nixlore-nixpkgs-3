From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lightdm: improve systemd service
Date: Sun, 06 Oct 2019 05:49:03 +0000
Message-ID: <70448.rc331772225@nixpkgs.nixlore.dev>
In-Reply-To: <70448.rc331742388@nixpkgs.nixlore.dev>
References: <70448@nixpkgs.nixlore.dev> <70448.rc331742388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70448#discussion_r331772225
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
> @@ -220,6 +220,36 @@ in
> [...]
> +      "systemd-machined.service"
> +      "systemd-user-sessions.service"
> +      "getty@tty7.service"
> +      "user.slice"
> +    ];
> +
> +    systemd.services.display-manager.requires = [
> +      "user.slice"

Ah, right, perhaps add some links to where you got the different pieces then? Not a big deal though.
