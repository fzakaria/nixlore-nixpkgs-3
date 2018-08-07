From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GVim built against GTK 3 can't find icons
Date: Tue, 07 Aug 2018 20:38:17 +0000
Message-ID: <44580.c411194142@nixpkgs.nixlore.dev>
In-Reply-To: <44580@nixpkgs.nixlore.dev>
References: <44580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44580#issuecomment-411194142
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I'm unfamiliar with GVim's dialogues, I see that adding `wrapGAppsHook` to its `nativeBuildInputs` does allow it to display a file-chooser dialogue; however, for me, opening this file-chooser dialogue produces many of the following warnings:

```
(gvim:21398): dconf-WARNING **: 20:08:07.668: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```

---

Adding `gnome3.adwaita-icon-theme` to `environment.systemPackages` indeed does fix the warning from my initial report (thanks!). Should the NixOS manual suggest, as it currently does not, installing such an icon theme if one doesn't install a desktop environment?

Even with the `adwaita-icon-theme` installed, opening GVim's find/replace dialogue produces the following warning, which I suppose indicates some further GNOME package I'm missing:

```
(gvim:21404): Gtk-WARNING **: 20:28:51.298: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/bullet-symbolic.svg.
This may indicate that pixbuf loaders or the mime database could not be found.
```
