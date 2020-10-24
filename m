From: "klorax" <klorax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install a new KDE theme
Date: Sat, 24 Oct 2020 19:07:25 +0000
Message-ID: <76615.c716040829@nixpkgs.nixlore.dev>
In-Reply-To: <76615@nixpkgs.nixlore.dev>
References: <76615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76615#issuecomment-716040829
X-GitHub-Login: klorax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally had some time to look into this.

# `knsrcfiles` Path
My comment above is inaccurate, the **new** path (including in Arch) is: `/usr/share/knsrcfiles/`. `/etc/xdg/` is a **legacy** path that still works: https://phabricator.kde.org/D21259

# Error
This might be more than one issue, as @JonathanReeve above had problems with `colorschemes`.

To check for which specific error you get, download the look-and-feel theme (now called global theme) `FILENAME.tar.xz` and run:

```
kpackagetool5 -t Plasma/LookAndFeel -i FILENAME.tar.xz
```

# Error with GTK2/3 Themes
The problem (for me) was that the filename for the GTK2/3 themes had changed from `cgctheme.knsrc` and `cgcgtk3.knsrc` to `gtk2_themes.knsrc` and `gtk3_themes.knsrc`: https://phabricator.kde.org/D26717

As a workaround one can make a copy with the old filenames, e.g.:

```shell
sudo cp /usr/share/knsrcfiles/gtk2_themes.knsrc /usr/share/knsrcfiles/cgctheme.knsrc
sudo cp /usr/share/knsrcfiles/gtk3_themes.knsrc /usr/share/knsrcfiles/cgcgtk3.knsrc
```

# Solution for GTK2/3 Themes
The real solution is to update old themes. The global theme include a `metadata.desktop` file which includes one line with dependencies, e.g.:

```xml
X-KPackage-Dependencies=kns://cgcgtk3.knsrc/api.kde-look.org/IDNUMBER,...
```

which should be updated to:
```xml
X-KPackage-Dependencies=kns://gtk3_themes.knsrc/api.kde-look.org/IDNUMBER,...
```
