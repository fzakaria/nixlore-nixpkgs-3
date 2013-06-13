From: "suhailshergill" <suhailshergill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coq-8.4: coqide fontconfig pango warning
Date: Thu, 13 Jun 2013 23:42:08 +0000
Message-ID: <620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/620
X-GitHub-Login: suhailshergill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

invoking coqide gives the following warning messages:

```
shergill@al-laptop: shergill$ coqide
Gtk-Message: Failed to load module "overlay-scrollbar"
Gtk-Message: Failed to load module "canberra-gtk-module"
Fontconfig warning: line 26: empty font directory name ignored

(coqide:17105): Pango-WARNING **: failed to choose a font, expect ugly output. engine-type='PangoRenderFc', script='common'

(coqide:17105): Pango-WARNING **: failed to choose a font, expect ugly output. engine-type='PangoRenderFc', script='latin'
```

in the coqide window all the text is replaced by blank rectangles.

**workaround** (as suggested by ocharles on irc): if you set the FONTCONFIG_FILE environment variable, everything works. eg:

```
shergill@al-laptop: shergill$ FONTCONFIG_FILE=/etc/fonts/fonts.conf coqide
```

the above was observed on ubuntu 13.04 with gdm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/620
