From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeDesktopItem: key "Encoding" in group "Desktop Entry" is deprecated
Date: Mon, 29 Sep 2014 16:33:52 +0000
Message-ID: <4319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4319
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a derivation containing:

```
desktopItem = makeDesktopItem {
  name = "Pharo";
  exec = "${executable-name}";
  icon = "pharo";
  comment = "Launcher for Pharo distributions";
  desktopName = "Pharo";
  genericName = "Pharo";
  categories = "Development;";
};
```

The desktop file validator shows a warning:

``` bash
$ desktop-file-validate result/share/applications/Pharo.desktop 
result/share/applications/Pharo.desktop: warning: key "Encoding" in group "Desktop Entry" is deprecated
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4319
