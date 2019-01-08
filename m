From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add GNOME Flashback support
Date: Tue, 08 Jan 2019 21:44:59 +0000
Message-ID: <47451.c452462932@nixpkgs.nixlore.dev>
In-Reply-To: <47451@nixpkgs.nixlore.dev>
References: <47451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47451#issuecomment-452462932
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the expression:

> `buildDepends`

Those are not necessary, they are not ran during build.

> `XDG_DATA_DIRS`

Yeah, `wrapGAppsHook` to https://github.com/NixOS/nixpkgs/blob/e012ec5b1480f7a76a1509e06ced9c53010b30d9/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix#L57 will probably do it. Maybe it will even allow to get rid of the rest of the `XDG_DATA_DIRS` setting in `libexec/gnome-flashback-xmonad`.

> `--disable-acceleration-check`

Maybe add a comment why this is necessary.

> `--debug`

should not be necessary, `services.xserver.desktopManager.gnome3.debug` option should enable it.

Otherwise it looks good to me and should be fine for a NixOS module.
