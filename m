From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrapping environment variables in GNOME 3 applications
Date: Tue, 22 Mar 2016 15:34:19 +0000
Message-ID: <14120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14120
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that all nix expressions for gnome3 applications need revision regarding environment variables wrapping.

For instance  on my unstable NixOS system I have

```
    gnome3.dconf-editor
    gnome3.eog
    gnome3.epiphany
    gnome3.evince
    gnome3.file-roller
    gnome3.gedit
    gnome3.gnome-calculator
    gnome3.gnome_terminal
    gnome3.nautilus
```

on `environment.systemPackages` on my configuration. All of them (except `gnome-terminal`, which I have already fixed), when run outside of gnome3, are giving error messages like

```
GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
```

I think they may be fixed by replacing uses of `wrapProgram` to explicitly fix binaries, by `wrapGAppsHook`, which automatically fixes them wrapping environment variables.

EDIT: In some cases it also needs to add a dependency on `gnome3.dconf`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14120
