From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-desktop: (linux) init at 7.49.0
Date: Mon, 28 Dec 2026 15:59:44 +0000
Message-ID: <606855.c8156068229@nixpkgs.nixlore.dev>
In-Reply-To: <606855@nixpkgs.nixlore.dev>
References: <606855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606855#issuecomment-8156068229
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228155944.eu9RfhndEyuGMhWotzvR0JlgH1zLw7GS-5M3kxrl-fc@z>

Tested on NixOS, KDE Wayland with nix run. notion:// links didn't open the app.

I think the cause is that the app sets its desktop name only inside Flatpak:
```js
const e=process.env.FLATPAK_ID;e&&r.app.setDesktopName(e)
```
Outside Flatpak it should therefore default to `Notion.desktop`, but the package installs `com.notion.app.desktop.notion.desktop`.

After I added a user-level Notion.desktop, a link opened with xdg-open reached the running app. Suggestion: install the desktop entry as `Notion.desktop`. I haven't tested that change in the package.

Something along
```patch
-    substituteInPlace $out/share/applications/com.notion.app.desktop.notion.desktop \
+    mv $out/share/applications/com.notion.app.desktop.notion.desktop \
+      $out/share/applications/Notion.desktop
+
+    substituteInPlace $out/share/applications/Notion.desktop \
       --replace-fail 'Exec=electron-wrapper %u' $'Exec=notion-desktop %u\nStartupWMClass=notion'
```
