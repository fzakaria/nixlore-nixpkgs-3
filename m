From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK3 apps have no widget themes
Date: Wed, 19 Nov 2014 17:42:21 +0000
Message-ID: <5053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5053
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK3 apps have no themes when run outside of Gnome. For example, with `gnome_themes_standard` installed in the user profile and the theme set to Adwaita, running

```
evince
```

has no theming. If you set `GTK_DATA_PREFIX` instead,

```
GTK_DATA_PREFIX=$HOME/.nix-profile evince
```

it is themed correctly. If the theme is installed in the system profile, set `GTK_DATA_PREFIX` appropriately.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5053
