From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix .desktop file name
Date: Thu, 16 Nov 2017 02:41:47 +0000
Message-ID: <23518.c344797963@nixpkgs.nixlore.dev>
In-Reply-To: <23518@nixpkgs.nixlore.dev>
References: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518#issuecomment-344797963
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the shortcut, confirmed no hits for `grep chrom ~/.config/plasma-org.kde.plasma.desktop-appletsrc`, rebooted, re-added the shortcut, and I still find:

```
$ grep -i chrom plasma-org.kde.plasma.desktop-appletsrc 
launcherUrls=file:///run/current-system/sw/share/applications/firefox.desktop,file:///run/current-system/sw/share/applications/org.kde.konsole.desktop,file:///run/current-system/sw/share/applications/gqview.desktop,file:///run/current-system/sw/share/applications/kde4/amarok.desktop,file:///run/current-system/sw/share/applications/gnucash.desktop,file:///run/current-system/sw/share/applications/calc.desktop,file:///run/current-system/sw/share/applications/writer.desktop,file:///run/current-system/sw/share/applications/org.kde.dolphin.desktop,file:///run/current-system/sw/share/applications/chromium.desktop

$ ls -l /run/current-system/sw/share/applications/chr*
lrwxrwxrwx 1 root root 109 Dec 31  1969 /run/current-system/sw/share/applications/chromium-browser.desktop -> /nix/store/6i0g7zhkxsq26g7bizs7mhycyqqwwjm6-chromium-62.0.3202.89/share/applications/chromium-browser.desktop
```

I also confirmed that the Chromium menu item on the KDE "start" menu is still failing.  Specifically, clicking it produces these dialogs:

![chrome-dialog](https://user-images.githubusercontent.com/854319/32871154-6b83f3bc-ca4d-11e7-953b-1d935f52d822.png)
![chrome-dialog-2](https://user-images.githubusercontent.com/854319/32871182-9a093152-ca4d-11e7-94bd-3549c253935f.png)

Still can't find anyplace that's storing this old shortcut name.  :(

(In the meantime, I've just locally reverted c7f00e361e48c0a25a9fc3903ead94901c3f418d.)
