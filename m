From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications are missing icons in gnome-shell activity and dock (not reproducible in a fresh account)
Date: Mon, 03 Sep 2018 08:26:39 +0000
Message-ID: <45935.c418040145@nixpkgs.nixlore.dev>
In-Reply-To: <45935@nixpkgs.nixlore.dev>
References: <45935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45935#issuecomment-418040145
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that my icons are in place:
```shellSession
$ ls /nix/store/*-vlc-*/share/icons/hicolor/*/apps/*.png
/nix/store/bjh7z6mcx1jhgmdfn72gp70j049cw6b3-vlc-3.0.3/share/icons/hicolor/128x128/apps/vlc-kb.png
/nix/store/bjh7z6mcx1jhgmdfn72gp70j049cw6b3-vlc-3.0.3/share/icons/hicolor/128x128/apps/vlc.png
/nix/store/bjh7z6mcx1jhgmdfn72gp70j049cw6b3-vlc-3.0.3/share/icons/hicolor/128x128/apps/vlc-xmas.png
/nix/store/bjh7z6mcx1jhgmdfn72gp70j049cw6b3-vlc-3.0.3/share/icons/hicolor/16x16/apps/vlc.png
/nix/store/bjh7z6mcx1jhgmdfn72gp70j049cw6b3-vlc-3.0.3/share/icons/hicolor/256x256/apps/vlc.png
/nix/store/bjh7z6mcx1jhgmdfn72gp70j049cw6b3-vlc-3.0.3/share/icons/hicolor/32x32/apps/vlc.png
/nix/store/bjh7z6mcx1jhgmdfn72gp70j049cw6b3-vlc-3.0.3/share/icons/hicolor/48x48/apps/vlc.png
/nix/store/bjh7z6mcx1jhgmdfn72gp70j049cw6b3-vlc-3.0.3/share/icons/hicolor/48x48/apps/vlc-xmas.png
```

@jtojnar, could you suggest me some documentation or explain how icon lookup works in GNOME Shell, so that i could try to trace where it breaks?

By the way, from which directory did you execute this line?
```ShellSession
$ find $(nix-build -A chromium)/share/icons -follow -name chromium.png
```
