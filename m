From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swappy: Init at 1.2.1
Date: Sun, 12 Jul 2020 00:26:48 +0000
Message-ID: <81116.c657153356@nixpkgs.nixlore.dev>
In-Reply-To: <81116@nixpkgs.nixlore.dev>
References: <81116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81116#issuecomment-657153356
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems `gio-sharp` can be removed too.

I was able to build using:

```nix
  nativeBuildInputs = [ glib meson ninja pkgconfig cmake scdoc ];
  buildInputs = [ cairo pango gtk libnotify wayland glib ];
  strictDeps = true;
```

Not sure why I need `glib` in both places.
