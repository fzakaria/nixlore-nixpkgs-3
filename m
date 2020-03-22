From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: fix lirc support
Date: Sun, 22 Mar 2020 16:42:12 +0000
Message-ID: <83131.rc396114640@nixpkgs.nixlore.dev>
In-Reply-To: <83131.patch.8f12a72488a5@nixpkgs.nixlore.dev>
References: <83131@nixpkgs.nixlore.dev> <83131.patch.8f12a72488a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83131#discussion_r396114640
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/kodi.nix b/nixos/modules/services/x11/desktop-managers/kodi.nix
> @@ -20,7 +20,7 @@ in
>      services.xserver.desktopManager.session = [{
>        name = "kodi";
>        start = ''
> -        ${pkgs.kodi}/bin/kodi --lircdev /run/lirc/lircd --standalone &
> +        LIRC_SOCKET_PATH=/run/lirc/lircd ${pkgs.kodi}/bin/kodi --standalone &

Did that change with an upgrade of Kodi?
