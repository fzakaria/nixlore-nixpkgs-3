From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 21:59:05 +0000
Message-ID: <71095.rc334299038@nixpkgs.nixlore.dev>
In-Reply-To: <71095.patch.a4916fdea568@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.patch.a4916fdea568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334299038
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,40 +1,67 @@
> [...]
> +        (mkEnable (elem f enabledFlavours && inputsSatisfied) ("pinentry-" + flag));
> +
> +  flavourInfo = {
> +    curses = { bin = "curses"; buildInputs = [ ncurses ]; };
> +    tty = { bin = "tty"; flag = "tty"; };
> +    gtk2 = { bin = "gtk-2"; flag = "gtk2"; buildInputs = [ gtk2 ]; };
> +    gnome3 = { bin = "gnome3"; flag = "gnome3"; buildInputs = [ gcr ]; };
> +    qt = { bin = "qt"; flag = "qt"; buildInputs = [ qt.qtbase ]; };

We should add `wrapQtAppsHook` to `nativeBuildInputs` and set `dontWrapQtApps = true` and wrap the qt output manually.
