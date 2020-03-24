From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pango-querymodules > '/etc/pango/pango.modules'
Date: Tue, 24 Mar 2020 15:56:31 +0000
Message-ID: <83298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83298
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
While trying to install a gog program via `steam-run ./gog_hyper_light_drifter_2.8.0.9.sh`, I got:
```
(mojosetup:7374): Gtk-WARNING **: Unable to locate theme engine in module_path: "pixmap",

(mojosetup:7374): Gtk-WARNING **: Could not find the icon 'system-software-installer'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases

(mojosetup:7374): Pango-CRITICAL **: No modules found:
No builtin or dynamically loaded modules were found.
PangoFc will not work correctly.
This probably means there was an error in the creation of:
  '/etc/pango/pango.modules'
You should create this file by running:
  pango-querymodules > '/etc/pango/pango.modules'

(mojosetup:7374): Pango-WARNING **: failed to choose a font, expect ugly output. engine-type='PangoRenderFc', script='latin'

(mojosetup:7374): Pango-WARNING **: failed to choose a font, expect ugly output. engine-type='PangoRenderFc', script='common'

```

The installer runs fine but shows squares instead of proper characters.

This is on nixos-unstable. I tried to nix-locate a pango-querymodules zihtout success. I might look into it later but post his in case someone already has a solution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83298
