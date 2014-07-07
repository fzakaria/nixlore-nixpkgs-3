From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-xkb-plugin not working
Date: Mon, 07 Jul 2014 13:11:07 +0000
Message-ID: <3203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3203
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the plugin to the panel works just fine (it'll show the current keyboard layout and the preferences dialog seems to behave correctly), but actually switching between languages doesn't. Clicking the panel does not have any effect.

`xfce4-panel`, running with `PANEL_DEBUG=1`, yields the following information:

```
xfce4-panel(application): saving /panels/panel-1: ids=false, providers=true
[1404738289,000,xklavier_config_xkb.c:xkl_config_get_keyboard/]     Could not exec /nix/store/gvf3pbzb37cz03m5cr872iih6s4pzxz9-xkeyboard-config-2.11/etc/X11/xkb/xkbcomp: 2
[1404738289,000,xklavier_config_xkb.c:xkl_config_get_keyboard/]     Could not open the temporary xkm file /tmp/file49Rcfq
```

Apparently, the xkb plugin doesn't find xkbcomp where it expects it to be.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3203
