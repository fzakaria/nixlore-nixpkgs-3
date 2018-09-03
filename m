From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications are missing icons in gnome-shell activity and dock (not reproducible in a fresh account)
Date: Mon, 03 Sep 2018 11:59:02 +0000
Message-ID: <45935.c418094021@nixpkgs.nixlore.dev>
In-Reply-To: <45935@nixpkgs.nixlore.dev>
References: <45935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45935#issuecomment-418094021
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the link to Icon Theme Specification.

Running `find` as you suggested for `vlc` icons, gave me this in the affected account:
```
find: ‘/etc/profiles/per-user/alexey/share’: No such file or directory
/home/alexey/.nix-profile/share/icons/hicolor/16x16/apps/vlc.png
/home/alexey/.nix-profile/share/icons/hicolor/128x128/apps/vlc.png
/home/alexey/.nix-profile/share/icons/hicolor/32x32/apps/vlc.png
/home/alexey/.nix-profile/share/icons/hicolor/256x256/apps/vlc.png
/home/alexey/.nix-profile/share/icons/hicolor/48x48/apps/vlc.png
find: ‘/nix/var/nix/profiles/default/share’: No such file or directory
```
and the same thing in the fresh account.

I tried
```ShellSession
$ xdg-open /home/alexey/.nix-profile/share/icons/hicolor/256x256/apps/vlc.png
```
and it worked fine.

(There was a small anomaly in `128x128` sizes: the old account had a symlink for `vlc.png` there as usual, but the fresh account had actual files (or hardlinks?) with permissions `-r--r--r--`.)

Looking for `inkscape` icons finds strictly more files in the affected account than in the fresh one:
```
find: ‘/etc/profiles/per-user/alexey/share’: No such file or directory
/home/alexey/.nix-profile/share/icons/hicolor/16x16/apps/inkscape.png
/home/alexey/.nix-profile/share/icons/hicolor/24x24/apps/inkscape.png
/home/alexey/.nix-profile/share/icons/hicolor/32x32/apps/inkscape.png
/home/alexey/.nix-profile/share/icons/hicolor/256x256/apps/inkscape.png
/home/alexey/.nix-profile/share/icons/hicolor/48x48/apps/inkscape.png
/home/alexey/.nix-profile/share/icons/hicolor/22x22/apps/inkscape.png
/home/alexey/.nix-profile/share/icons/HighContrast/16x16/apps/inkscape.png
/home/alexey/.nix-profile/share/icons/HighContrast/24x24/apps/inkscape.png
/home/alexey/.nix-profile/share/icons/HighContrast/32x32/apps/inkscape.png
/home/alexey/.nix-profile/share/icons/HighContrast/256x256/apps/inkscape.png
/home/alexey/.nix-profile/share/icons/HighContrast/48x48/apps/inkscape.png
/home/alexey/.nix-profile/share/icons/HighContrast/22x22/apps/inkscape.png
find: ‘/nix/var/nix/profiles/default/share’: No such file or directory
/run/current-system/sw/share/icons/HighContrast/16x16/apps/inkscape.png
/run/current-system/sw/share/icons/HighContrast/24x24/apps/inkscape.png
/run/current-system/sw/share/icons/HighContrast/32x32/apps/inkscape.png
/run/current-system/sw/share/icons/HighContrast/256x256/apps/inkscape.png
/run/current-system/sw/share/icons/HighContrast/48x48/apps/inkscape.png
/run/current-system/sw/share/icons/HighContrast/22x22/apps/inkscape.png
```
Nothing is found in `~/.nix-profile/share/icons/HighContrast/` in the fresh account.
