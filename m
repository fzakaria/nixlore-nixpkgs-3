From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio does not install a desktop file
Date: Tue, 17 Jul 2018 20:22:57 +0000
Message-ID: <43688.c405715265@nixpkgs.nixlore.dev>
In-Reply-To: <43688@nixpkgs.nixlore.dev>
References: <43688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43688#issuecomment-405715265
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this wasn't on purpose (I tend to miss such things, as I'm using i3).

If you need an example you can have a look at the [desktop file from the Arch package](https://aur.archlinux.org/cgit/aur.git/tree/android-studio.desktop?h=android-studio):
```
[Desktop Entry]
Version=1.0
Type=Application
Name=Android Studio
Exec=android-studio %f
Icon=android-studio
Comment=The official Android IDE
Categories=Development;IDE;
Terminal=false
StartupNotify=true
StartupWMClass=jetbrains-studio
MimeType=application/x-extension-iml;
```

And you can use the icon from `bin/studio.png`:
```
  # Add the icon and desktop file
  install -Dm644 bin/studio.png $pkgdir/usr/share/pixmaps/$pkgname.png
  install -Dm644 $srcdir/$pkgname.desktop $pkgdir/usr/share/applications/$pkgname.desktop
```

I assume the name of the files should depend on the channel (stable, beta, dev, canary) to avoid collisions. It would probably be the best to pass an additional attribute `channel` to `mkStudio`.

A PR would be very welcome :)
