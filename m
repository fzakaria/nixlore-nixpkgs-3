From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK+ 3.0: fix theming
Date: Thu, 06 Feb 2014 23:24:20 +0000
Message-ID: <1700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1700
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, now we compile networkmanager-applet with gtk-3 and theming is missing, even under Xfce.

I managed to load nm-applet with gtk3 theme, but it's ugly. To reproduce try:

```
GTK_DATA_PREFIX=/run/current-system/sw/ GTK_PATH=$GTK_PATH:/run/current-system/sw/lib/gtk-3.0 nm-applet
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1700
