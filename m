From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] conky: added double buffer support
Date: Sun, 26 Jun 2016 12:50:45 +0000
Message-ID: <16515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16515
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my setup (xmonad + compton + conky) I encountered problems with background color and transparency in conky. The background was always black disregarding the color in the config file. And enabling option `own_window_argb_visual` caused the following error:

```
X Error of failed request:  BadMatch (invalid parameter attributes)
  Major opcode of failed request:  62 (X_CopyArea)
  ...
```

I adopted solution found on [the archlinux forum](https://bbs.archlinux.org/viewtopic.php?pid=1540889#p1540889), that simply enables double buffer option. In [the official packages](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/conky#n35) they do it by default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16515
base-commit: 156105c489f52695492c407b0c0ae606883d27c0
