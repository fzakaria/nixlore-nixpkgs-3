From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cdemu packages and module
Date: Tue, 10 Feb 2015 13:04:46 +0000
Message-ID: <6278.c73695659@nixpkgs.nixlore.dev>
In-Reply-To: <6278@nixpkgs.nixlore.dev>
References: <6278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6278#issuecomment-73695659
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I'm playing around with gnome3.gnome_icon_theme_symbolic, it doesn't seem to pull anything else from gnome, so I might as well use it. I'm a bit confused on how to configure it, though:
- `$XDG_ICON_DIRS` expands to nothing at build time
- If I use `--prefix XDG_DATA_DIRS : "$XDG_DATA_DIRS"`, it finds the icons, however, if I `--set` it, no icons are found, same as if the icon theme wasn't in buildInputs
- If I `--set GDK_PIXBUF_MODULES_FILE "$GDK_PIXBUF_MODULE_FILE"`, it ignores the gnome icon theme and uses the hicolor one (where the trash icon is also missing)
