From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-desktop: init at 4.4.0
Date: Mon, 20 Jan 2020 00:42:04 +0000
Message-ID: <78060.r345040138@nixpkgs.nixlore.dev>
In-Reply-To: <78060@nixpkgs.nixlore.dev>
References: <78060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78060#pullrequestreview-345040138
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There's optional alsa support https://github.com/linuxmint/cinnamon-desktop/blob/8fa6c1e329ab5b57f4df566d332fe112b58f5bff/meson_options.txt#L5, not sure if we want that.

There's some libraries in `Requries` and I not sure if they're relevant for the `girs`
```
cvc.pc
Requires: gio-2.0, libpulse, libpulse-mainloop-glib, gobject-2.0

cinnamon-desktop.pc
Requires: gtk+-3.0
```

That's `glib` `gtk3` and `pulseaudio`.
