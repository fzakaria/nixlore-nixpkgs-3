From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Mon, 28 Aug 2017 14:40:07 +0000
Message-ID: <28053.rc135541798@nixpkgs.nixlore.dev>
In-Reply-To: <28053.patch.932b1673219a@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev> <28053.patch.932b1673219a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#discussion_r135541798
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -103,14 +103,29 @@ in
> [...]
> +      "systemd-machined.service"
> +      "systemd-user-sessions.service"
> +      "getty@tty1.service"
> +    ];
> +
> +    systemd.services.display-manager.conflicts = [ "getty@tty1.service" ];
> +    systemd.services.display-manager.serviceConfig = {
> +        # Restart = "always"; - already defined in xserver.nix

The indentation should be two spaces
