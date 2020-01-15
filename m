From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dino: Crash when trying to select file do send
Date: Wed, 15 Jan 2020 17:40:52 +0000
Message-ID: <77774.c574772100@nixpkgs.nixlore.dev>
In-Reply-To: <77774@nixpkgs.nixlore.dev>
References: <77774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77774#issuecomment-574772100
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this bug using the same nixpkgs version as used for this issue report. It's also weird that it cannot find the file chooser schema, since it is in XDG_DATA_DIRS:

```
$ grep XDG_DATA_DIRS $(which dino)
export XDG_DATA_DIRS='/nix/store/v1172q7ilr3d5fjxkfn5vk8gn1kv6pz9-gtk+3-3.24.10/share:/nix/store/gkwjhmb3w0gni8qdjarcygi7rcbvr312-adwaita-icon-theme-3.32.0/share:/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share:/nix/store/f79yyid47b9ri0kf2czp7rka9vfpljzm-cups-2.2.12/share:/nix/store/v1172q7ilr3d5fjxkfn5vk8gn1kv6pz9-gtk+3-3.24.10/share:/nix/store/gkwjhmb3w0gni8qdjarcygi7rcbvr312-adwaita-icon-theme-3.32.0/share:/nix/store/hlggana9n2xczmz4gl40xbsyqdai6fvv-hicolor-icon-theme-0.17/share:/nix/store/f79yyid47b9ri0kf2czp7rka9vfpljzm-cups-2.2.12/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/v1172q7ilr3d5fjxkfn5vk8gn1kv6pz9-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10:/nix/store/89m41j58qnm1sqkzldmfnkv9id9qbb5l-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0:/nix/store/v1172q7ilr3d5fjxkfn5vk8gn1kv6pz9-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10:/nix/store/89m41j58qnm1sqkzldmfnkv9id9qbb5l-gsettings-desktop-schemas-3.32.0/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/z4hn0spxrv3b62bss114fg2g79kb7dx5-dino-unstable-2019-09-12/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIR
$ exa -T /nix/store/v1172q7ilr3d5fjxkfn5vk8gn1kv6pz9-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10/
/nix/store/v1172q7ilr3d5fjxkfn5vk8gn1kv6pz9-gtk+3-3.24.10/share/gsettings-schemas/gtk+3-3.24.10
└── glib-2.0
   └── schemas
      ├── gschemas.compiled
      ├── org.gtk.Demo.gschema.xml
      ├── org.gtk.Settings.ColorChooser.gschema.xml
      ├── org.gtk.Settings.Debug.gschema.xml
      ├── org.gtk.Settings.EmojiChooser.gschema.xml
      └── org.gtk.Settings.FileChooser.gschema.xml
```
