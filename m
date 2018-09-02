From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications are missing icons in gnome-shell activity and dock (not reproducible in a fresh account)
Date: Sun, 02 Sep 2018 13:44:55 +0000
Message-ID: <45935.c417931923@nixpkgs.nixlore.dev>
In-Reply-To: <45935@nixpkgs.nixlore.dev>
References: <45935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45935#issuecomment-417931923
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did restart GNOME Shell (using `alt`-`f2` `r`) because the launchers would not appear without it due to https://github.com/NixOS/nixpkgs/issues/12757.

Firefox issue was caused by a broken symlink in the package. Also unrelated,
Libreoffice had a [similar issue](https://github.com/NixOS/nixpkgs/issues/34806#issuecomment-385298626) caused by a wrong `Icon=` value in the desktop file, but that has been fixed as well.

Chromium’s icon matches, therefore the issue must be unrelated to those two:
```ShellSession
$ grep Icon $(nix-build -A chromium)/share/applications/chromium-browser.desktop
Icon=chromium
$ find $(nix-build -A chromium)/share/icons -follow -name chromium.png
/nix/store/hmnd65lwj5zgd3hm18s1h8sahspjkfs2-chromium-68.0.3440.106/share/icons/hicolor/24x24/apps/chromium.png
/nix/store/hmnd65lwj5zgd3hm18s1h8sahspjkfs2-chromium-68.0.3440.106/share/icons/hicolor/256x256/apps/chromium.png
/nix/store/hmnd65lwj5zgd3hm18s1h8sahspjkfs2-chromium-68.0.3440.106/share/icons/hicolor/48x48/apps/chromium.png
/nix/store/hmnd65lwj5zgd3hm18s1h8sahspjkfs2-chromium-68.0.3440.106/share/icons/hicolor/64x64/apps/chromium.png
/nix/store/hmnd65lwj5zgd3hm18s1h8sahspjkfs2-chromium-68.0.3440.106/share/icons/hicolor/128x128/apps/chromium.png
/nix/store/hmnd65lwj5zgd3hm18s1h8sahspjkfs2-chromium-68.0.3440.106/share/icons/hicolor/22x22/apps/chromium.png
```
