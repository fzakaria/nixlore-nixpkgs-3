From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lightdm: improve systemd service
Date: Sat, 05 Oct 2019 12:28:12 +0000
Message-ID: <70448.rc331745102@nixpkgs.nixlore.dev>
In-Reply-To: <70448.rc331742388@nixpkgs.nixlore.dev>
References: <70448@nixpkgs.nixlore.dev> <70448.rc331742388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70448#discussion_r331745102
X-GitHub-Login: worldofpeace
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

It appears they've never officially distributed any configurations
* https://github.com/canonical/lightdm/blob/master/debian/lightdm.service

same goes for PAM etc.
