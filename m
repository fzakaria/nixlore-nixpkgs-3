From: "ryangalamb" <ryangalamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes on upload
Date: Mon, 07 Dec 2020 23:54:07 +0000
Message-ID: <58273.c740253071@nixpkgs.nixlore.dev>
In-Reply-To: <58273@nixpkgs.nixlore.dev>
References: <58273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58273#issuecomment-740253071
X-GitHub-Login: ryangalamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uninstalling and reinstalling slack fixed this problem for me (`nix-env --uninstall slack; nix-env -iA nixpkgs.slack`).

It looks like slack was looking for some things in the wrong place:
```
Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /run/current-system/sw/share/icons/Papirus-Dark/16x16/actions/image-missing.svg: Unable to load image-loading module: /nix/store/mm9ck1cv7zygpylzzfgfc2laphi8kxpl-librsvg-2.48.8/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so: /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/mm9ck1cv7zygpylzzfgfc2laphi8kxpl-librsvg-2.48.8/lib/librsvg-2.so.2) (gdk-pixbuf-error-quark, 5)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /run/current-system/sw/share/icons/Papirus-Dark/16x16/actions/image-missing.svg: Unable to load image-loading module: /nix/store/mm9ck1cv7zygpylzzfgfc2laphi8kxpl-librsvg-2.48.8/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so: /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/mm9ck1cv7zygpylzzfgfc2laphi8kxpl-librsvg-2.48.8/lib/librsvg-2.so.2) (gdk-pixbuf-error-quark, 5)
```
