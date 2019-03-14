From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Invalid syntax of GDM dconf profile
Date: Thu, 14 Mar 2019 01:26:30 +0000
Message-ID: <57616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57616
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in https://github.com/NixOS/nixpkgs/issues/54150, https://github.com/NixOS/nixpkgs/commit/1af8f3a980bb8ac92f5c09ac23cca4781571bcd1 broke the syntax of GDM dconf profile.

* https://developer.gnome.org/dconf/unstable/dconf-overview.html#id-1.2.5
* https://gitlab.gnome.org/GNOME/dconf/blob/9c4a4f2baef7c35934a8b05fb61148f0a356940d/engine/dconf-engine-profile.c#L110-138
* https://gitlab.gnome.org/GNOME/dconf/blob/9c4a4f2baef7c35934a8b05fb61148f0a356940d/engine/dconf-engine-source.c#L74-128

https://github.com/NixOS/nixpkgs/blob/cd29409a4594ce0fbe82e375ae921c1f6d41a7f6/nixos/modules/services/x11/display-managers/gdm.nix#L157-L160

```
Mar 14 01:18:29 nixos .gsd-color-wrap[866]: unknown dconf database description: /nix/store/95j1l8952q7k4k1dpx0ah3rv8vh90csk-gdm-3.30.3/share/dconf/profile/gdm
Mar 14 01:18:29 nixos .gsd-color-wrap[866]: unable to open file '/etc/dconf/db/local': Failed to open file “/etc/dconf/db/local”: open() failed: No such file or directory; expect degraded performance
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57616
