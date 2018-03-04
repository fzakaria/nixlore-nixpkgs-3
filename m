From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome-keyring: add option to enable the daemon as systemd service
Date: Sun, 04 Mar 2018 18:19:00 +0000
Message-ID: <36296.rc172058583@nixpkgs.nixlore.dev>
In-Reply-To: <36296.rc172050587@nixpkgs.nixlore.dev>
References: <36296@nixpkgs.nixlore.dev> <36296.rc172050587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36296#discussion_r172058583
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/gnome-keyring.nix b/nixos/modules/services/desktops/gnome3/gnome-keyring.nix
> @@ -12,13 +16,11 @@ with lib;
> [...]
> +      enable = mkEnableOption "gnome-keyring";
> +
> +      enableService = mkEnableOption "gnome-keyring-daemon" // {
>          description = ''
> -          Whether to enable GNOME Keyring daemon, a service designed to
> -          take care of the user's security credentials,
> -          such as user names and passwords.
> +          Whether to run a systemd service which runs the keyring daemon.

Arch wiki is also useful https://wiki.archlinux.org/index.php/GNOME/Keyring#Using_the_keyring_outside_GNOME
