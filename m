From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE5: keyboard layout switcher broken
Date: Tue, 07 Jun 2016 11:33:49 +0000
Message-ID: <16040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16040
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For some time I have no keyboard layout switcher anymore in the system tray, even though I have configured multiple layouts.
### Steps to reproduce

Configure multiple layouts in System Settings / Input Devices / Keyboard / Layouts and set 'Show layout indicator'. If I am correct a keyboard layout switcher should appear in the System Tray.

In the log I noticed

```
Jun 07 13:22:47 fr-laptop xsession[999]: org.kde.kurifilter-ikws: "Jun 07 13:21:15 fr-laptop xsession[999]: org.kde.kcm_keyboard: Can't open the xml file \"/usr/share/xml/iso-codes/iso_639_3.xml\""
```

It seems the following path is needed

```
/nix/store/nabhg70f4fyg3xhcm47mmcnrymjck410-iso-codes-3.56/share/xml/iso-codes/iso_639_3.xml
```
## Technical details
- System: NixOS: `16.09.git.5474d37 (Flounder)`

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16040
