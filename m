From: "bdimcheff" <bdimcheff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: fix gnome printing dialog crash
Date: Fri, 05 May 2017 14:47:40 +0000
Message-ID: <25518.c299485069@nixpkgs.nixlore.dev>
In-Reply-To: <25518@nixpkgs.nixlore.dev>
References: <25518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25518#issuecomment-299485069
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`GLib-GIO-ERROR **: Settings schema 'org.gnome.system.proxy' is not installed` and I'm running i3 from lightdm.  It does look like (in nixpkgs) gnome/kde/xfce login sets all sorts of variables that seem like they may cause the nondeterminism.

I just tried `nix-shell -p firefox --run "firefox" --pure` which actually _didn't_ crash when I tried to print, but it was missing all sorts of icons and stuff:

```
(firefox:1265): Gtk-WARNING **: Could not find the icon 'folder'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
        http://icon-theme.freedesktop.org/releases

(firefox:1265): Gtk-WARNING **: Error loading theme icon 'folder' for stock: Icon 'folder' not present in theme Adwaita

(firefox:1265): Gtk-WARNING **: Error loading theme icon 'dialog-warning' for stock: Icon 'dialog-warning' not present in theme Adwaita

(firefox:1265): Gtk-WARNING **: Error loading theme icon 'dialog-question' for stock: Icon 'dialog-question' not present in theme Adwaita
```

I wonder if firefox is detecting _some_ gnome3 stuff and so it's trying to use gnome3 everything, but with `--pure` there's not enough for it to even try?

Anyhow, my guess is if everything works with `--pure` it should work generally, no?  If that's the goal I can play around with it a bit and see if I can get it working.

fwiw chrome[ium] still crashes for me on the native print dialog without the wrapper.  I haven't tried `--pure` yet.
