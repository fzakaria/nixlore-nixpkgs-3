From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move extensions to separate output
Date: Mon, 18 Dec 2017 17:21:13 +0000
Message-ID: <32817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32817
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages build other plug-ins, modules or extensions for external software like Nautilus, GNOME Shell or even GTK (https://github.com/NixOS/nixpkgs/issues/18559#issuecomment-352232675). These plug-ins make sense only for a subset of users, for example, Dejà Dup plug-in for Nautilus is probably not needed in XFCE (they use Thunar instead of Nautilus).

The following new outputs could be introduced to derivations:

* `nautilusExtension`: `lib/nautilus/extensions-3.0` (e.g. `deja-dup`)
* `gnomeShellExtension`: `share/gnome-shell/extensions` (e.g. `gnome.pomodoro`, `gnome.gpaste`)
* `mozillaPlugin`: `lib/mozilla/plugins` (e.g. `gnome.evince`)
* `gtk3Module`: `lib/gtk-3.0/modules` (e.g. `gnome.caribou`)
* `thumbnailer`: `share/thumbnailers` + typically a program in `bin` (e.g. `libheif`)
* `gtk3ImModule`: `lib/gtk-3.0/immodules` (e.g. `ibus`)

There are also some paths like `share/applications/gnome-control-center/keybindings` or `share/gnome-shell/search-providers` but those only contain simple XML files so moving them out it probably more trouble than it’s worth.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32817
