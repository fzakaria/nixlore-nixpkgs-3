From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.gi-pangocairo fails to build
Date: Tue, 24 Jan 2017 16:34:55 +0000
Message-ID: <21993.c274857784@nixpkgs.nixlore.dev>
In-Reply-To: <21993@nixpkgs.nixlore.dev>
References: <21993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21993#issuecomment-274857784
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, `gi-gtk-examples` builds and runs fine _iff_:
1. all (ok, most) of the `gi` components are chosen to be the newest ones:
```
      haskell-gi = old.haskell-gi_0_20;
      haskell-gi-base = old.haskell-gi-base_0_20;
      gi-atk = old.gi-atk_2_0_11;
      gi-gobject = old.gi-gobject_2_0_11;
      gi-cairo = old.gi-cairo_1_0_11;
      gi-gdk = old.gi-gdk_3_0_11;
      gi-gio = old.gi-gio_2_0_11;
      gi-gdkpixbuf = old.gi-gdkpixbuf_2_0_11;
      gi-glib = old.gi-glib_2_0_11;
      gi-gtk = old.gi-gtk_3_0_11;
      gi-pango = old.gi-pango_1_0_11;
```
2. your override for `gi-pangocairo` derivation is applied
