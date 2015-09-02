From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] environment.pathsToLink = [ "/share" ];
Date: Wed, 02 Sep 2015 22:41:47 +0000
Message-ID: <9622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9622
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a few ours to figure out why mime file associations would no longer work and thumbnails in file managers wouldn't display after I got rid of GNOME.

Most desktops have added `/share` to `environment.pathsToLink` but that's not the default in system-path:

```
./e19.nix:    environment.pathsToLink = [ "/etc/enlightenment" "/etc/xdg" "/share/enlightenment" "/share/elementary" "/share/applications" "/share/locale" "/share/icons" "/share/themes" "/share/mime" "/share/desktop-directories" ];
./xfce.nix:    environment.pathsToLink = [ "/share/xfce4" "/share/themes" "/share/mime" "/share/desktop-directories" "/share/gtksourceview-2.0" ];
./gnome3.nix:    environment.pathsToLink = [ "/share" ];
./kde5.nix:    environment.pathsToLink = [ "/share" ];
./kde4.nix:    environment.pathsToLink = [ "/share" ];
```

`system-path.nix` had:

```
        "/share/doc"
        "/share/emacs"
        "/share/info"
        "/share/man"
        "/share/nano"
        "/share/org"
        "/share/terminfo"
        "/share/vim-plugins"
```

Wouldn't be a reasonable default to include `/share` there so that those of us who don't use desktops can use the mime stuff seamlessly? At the very least we should be adding `/share/mime` which is mentioned in `system-path.nix`:

``` nix
postBuild =
        ''
          if [ -x $out/bin/update-mime-database -a -w $out/share/mime/packages ]; then
              XDG_DATA_DIRS=$out/share $out/bin/update-mime-database -V $out/share/mime > /dev/null
          fi
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9622
base-commit: eba96b9f563e5df30f6efb77ac3b6383afb0a5ce
