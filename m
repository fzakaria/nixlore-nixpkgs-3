From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dino: Crash when trying to select file do send
Date: Wed, 15 Jan 2020 21:10:39 +0000
Message-ID: <77774.c574857612@nixpkgs.nixlore.dev>
In-Reply-To: <77774@nixpkgs.nixlore.dev>
References: <77774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77774#issuecomment-574857612
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use dino from unstable btw. Can also reproduce it on another system. Both use Pantheon desktop.
```
[davidak@X230:~]$ grep XDG_DATA_DIRS $(which dino)
export XDG_DATA_DIRS='/nix/store/z35jddx40ng6mwibz1i6yiignmhjgs3d-gtk+3-3.24.12/share:/nix/store/54xhhzsh6a193bzas73v9fa6g2dkmmj3-adwaita-icon-theme-3.34.3/share:/nix/store/yxjjf83pg81ij13219rw7bbzhnyhix0h-hicolor-icon-theme-0.17/share:/nix/store/96kim0nbs8qcjp55m2kbzn5vqi5jysh4-cups-2.3.0/share:/nix/store/z35jddx40ng6mwibz1i6yiignmhjgs3d-gtk+3-3.24.12/share:/nix/store/54xhhzsh6a193bzas73v9fa6g2dkmmj3-adwaita-icon-theme-3.34.3/share:/nix/store/yxjjf83pg81ij13219rw7bbzhnyhix0h-hicolor-icon-theme-0.17/share:/nix/store/96kim0nbs8qcjp55m2kbzn5vqi5jysh4-cups-2.3.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/z35jddx40ng6mwibz1i6yiignmhjgs3d-gtk+3-3.24.12/share/gsettings-schemas/gtk+3-3.24.12:/nix/store/6dp58w58hs7a6d3bq1i3va16834198wy-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0:/nix/store/z35jddx40ng6mwibz1i6yiignmhjgs3d-gtk+3-3.24.12/share/gsettings-schemas/gtk+3-3.24.12:/nix/store/6dp58w58hs7a6d3bq1i3va16834198wy-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/5hqbgk9gk95707di8dii9kvc86fllb7l-dino-unstable-2019-10-28/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS

[davidak@X230:~]$ exa -T /nix/store/z35jddx40ng6mwibz1i6yiignmhjgs3d-gtk+3-3.24.12/share/gsettings-schemas/gtk+3-3.24.12
/nix/store/z35jddx40ng6mwibz1i6yiignmhjgs3d-gtk+3-3.24.12/share/gsettings-schemas/gtk+3-3.24.12
└── glib-2.0
   └── schemas
      ├── gschemas.compiled
      ├── org.gtk.Demo.gschema.xml
      ├── org.gtk.Settings.ColorChooser.gschema.xml
      ├── org.gtk.Settings.Debug.gschema.xml
      ├── org.gtk.Settings.EmojiChooser.gschema.xml
      └── org.gtk.Settings.FileChooser.gschema.xml
```
FileChooser is also present here.

>Settings schema 'org.gtk.Settings.FileChooser' does not contain a key named 'show-type-column'

is literally wrong! The file contains:
```
    <key name='show-type-column' type='b'>
      <default>true</default>
      <summary>Show file types</summary>
      <description>
        Controls whether the file chooser shows a column with file types.
      </description>
    </key>
```
---

 - host os: `Linux 4.19.93, NixOS, 19.09.1815.caad1a78c47 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.09.1815.caad1a78c47, nixos-hardware, nixos-unstable-20.03pre208413.e1eedf29e5d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Also `nixos-unstable-20.03pre209250.7184df6beb8`

@Mic92 can you reproduce it there?
