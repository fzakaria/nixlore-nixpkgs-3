From: "grantwwu" <grantwwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #27757: Make Deluge only available under Python 2
Date: Wed, 16 Aug 2017 08:08:03 +0000
Message-ID: <27972.c322697487@nixpkgs.nixlore.dev>
In-Reply-To: <27972@nixpkgs.nixlore.dev>
References: <27972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27972#issuecomment-322697487
X-GitHub-Login: grantwwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of grepping strace output:
```
12363:access("/nix/store/aqw8yr4di0hb7acmfwzjb3siay386brg-gtk+-2.24.31/lib/gtk-2.0/2.10.0/x86_64-unknown-linux-gnu/engines/libadwaita.so", F_OK) = -1 ENOENT (No such file or directory)
12364:access("/nix/store/aqw8yr4di0hb7acmfwzjb3siay386brg-gtk+-2.24.31/lib/gtk-2.0/2.10.0/x86_64-unknown-linux-gnu/engines/libadwaita.la", F_OK) = -1 ENOENT (No such file or directory)
12365:access("/nix/store/aqw8yr4di0hb7acmfwzjb3siay386brg-gtk+-2.24.31/lib/gtk-2.0/2.10.0/engines/libadwaita.so", F_OK) = -1 ENOENT (No such file or directory)
12366:access("/nix/store/aqw8yr4di0hb7acmfwzjb3siay386brg-gtk+-2.24.31/lib/gtk-2.0/2.10.0/engines/libadwaita.la", F_OK) = -1 ENOENT (No such file or directory)
12367:access("/nix/store/aqw8yr4di0hb7acmfwzjb3siay386brg-gtk+-2.24.31/lib/gtk-2.0/x86_64-unknown-linux-gnu/engines/libadwaita.so", F_OK) = -1 ENOENT (No such file or directory)
12368:access("/nix/store/aqw8yr4di0hb7acmfwzjb3siay386brg-gtk+-2.24.31/lib/gtk-2.0/x86_64-unknown-linux-gnu/engines/libadwaita.la", F_OK) = -1 ENOENT (No such file or directory)
12369:access("/nix/store/aqw8yr4di0hb7acmfwzjb3siay386brg-gtk+-2.24.31/lib/gtk-2.0/engines/libadwaita.so", F_OK) = -1 ENOENT (No such file or directory)
12370:access("/nix/store/aqw8yr4di0hb7acmfwzjb3siay386brg-gtk+-2.24.31/lib/gtk-2.0/engines/libadwaita.la", F_OK) = -1 ENOENT (No such file or directory)
12372:(deluge:24985): Gtk-WARNING **: Unable to locate theme engine in module_path: "adwaita",
```
Looking at the wrapper script:

```
export XDG_DATA_DIRS=/nix/store/pd3rmbhbfkfbzdjwzvnkm4lxv7z037rz-gnome-themes-standard-3.22.1/share:/nix/store/2vhdylmqkbihlgkkw8jhazvp471i5s0j-adwaita-icon-theme-3.22.0/share:/nix/store/yjzx7x198zf980pbxj5wglppy66jf8qp-hicolor-icon-theme-0.15/share:/nix/store/8ri31nwplljyng2n540p2nqgr3b7qgba-cups-2.2.2/share${XDG_DATA_DIRS:+:}$XDG_DATA_DIRS
export XDG_DATA_DIRS=/nix/store/q254hkklbzjc2r0yaz4zdffi6yz79l5a-gtk+3-3.22.16/share/gsettings-schemas/gtk+3-3.22.16:/nix/store/whcdb5n5kd24rgd77l1jnkp3h5k6s1av-gsettings-desktop-schemas-3.22.0/share/gsettings-schemas/gsettings-desktop-schemas-3.22.0${XDG_DATA_DIRS:+:}$XDG_DATA_DIRS
export XDG_DATA_DIRS=/nix/store/6qidgc7gxbpi5j3lmbarq2a26cnlccp3-python2.7-deluge-1.3.15/share${XDG_DATA_DIRS:+:}$XDG_DATA_DIRS
```
It appears that `/lib` isn't being included:
```
grantwu@allegheny:/nix/store/pd3rmbhbfkfbzdjwzvnkm4lxv7z037rz-gnome-themes-standard-3.22.1 ⇒ tree lib
lib
└── gtk-2.0
    └── 2.10.0
        └── engines
            ├── libadwaita.la
            └── libadwaita.so

```

Anyone know what I'm doing wrong with `gnome3.gnome_themes_standard`?

Do we need to add a line here? https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L30
