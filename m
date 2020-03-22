From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: fix lirc support
Date: Sun, 22 Mar 2020 18:02:31 +0000
Message-ID: <83131.rc396122967@nixpkgs.nixlore.dev>
In-Reply-To: <83131.rc396114640@nixpkgs.nixlore.dev>
References: <83131@nixpkgs.nixlore.dev> <83131.rc396114640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83131#discussion_r396122967
X-GitHub-Login: ck3d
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

Lirc in Kodi is broken in nixos since more than two releases.

The argument --lircdev was removed with following commit, but broke lirc support:
https://github.com/xbmc/xbmc/commit/6e156bea5bf3a7fb8967e888238b6a07b967a90b

and following commit fixed it again:
https://github.com/xbmc/xbmc/commit/4ad8df65cd6e0987bbca84f0f1e477931532f186

These commits are both 2 years old.
