From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME keyboard shortcuts settings incomplete
Date: Sun, 03 Dec 2017 21:29:03 +0000
Message-ID: <19590.c348816140@nixpkgs.nixlore.dev>
In-Reply-To: <19590@nixpkgs.nixlore.dev>
References: <19590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19590#issuecomment-348816140
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the Control Center derivation only provides some keybindings:

```
$ ls $(nix-build -A gnome3.gnome_control_center)/share/gnome-control-center/keybindings
00-multimedia.xml
01-input-sources.xml
01-launchers.xml
01-screenshot.xml
01-system.xml
50-accessibility.xml
```

the others are part of other packages like GNOME Shell `$(nix-build -A gnome3.gnome_control_center)/share/gnome-control-center/keybindings/50-gnome-shell-system.xml` or GPaste.

The Control Center loads the bindings [here](https://github.com/GNOME/gnome-control-center/blob/0687a9b3aabddb3145f2d3b6dc41dad42d17bf88/panels/keyboard/cc-keyboard-manager.c#L565-L601), basically using `XDG_DATA_DIRS` to locate them. But even explicitly passing the path `env XDG_DATA_DIRS="$(nix-build -A gnome3.gnome_shell)/share" gnome-control-center keyboard` does not make the Windows section appear – though, strace confirms the file being read.

**Edit:** Nevermind, it looks like the navigation and windows keybindings come from `mutter`.
