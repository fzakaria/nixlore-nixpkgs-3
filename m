From: "yokto" <yokto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ibus: fix #16292
Date: Fri, 24 Jun 2016 13:30:43 +0000
Message-ID: <16475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16475
X-GitHub-Login: yokto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set GDK_PIXBUF_MODULE_FILE instead of prefixing it

> I think that would be fine for now. Technically, we need a way to merge loaders.cache files because the dependencies can change at runtime. (For example, if you use a theme with SVG icons, librsvg must be included in loaders.cache.)

I think librsvg is currently the only package from which loaders.cache is being used. The problem is that it's included twice. Once in the wrapper and once from the environmental variable set in

```
nixos/modules/services/x11/desktop-managers/kde5.nix
```

Also, usually GDK_PIXBUF_MODULE_FILE is set like this

```
--set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
```

In the ibus wrapper package this doesn't seem to work (probably because it uses runCommand not mkDerivation). That's probably why the path is given more explicitly.

Thanks for looking into it.

@ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16475
base-commit: a1884e63797cbc5f13a5a42663fa109aa2a86481
