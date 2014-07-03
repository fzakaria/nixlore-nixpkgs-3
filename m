From: "geraldus" <geraldus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-xkb-plugin fails to find xkbcomp (via libxklavier)
Date: Thu, 03 Jul 2014 20:39:18 +0000
Message-ID: <3173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3173
X-GitHub-Login: geraldus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have XFCE installed and `ru_RU.UTF-8` locale. Cyrillic characters are rendered well everywhere except of Terminal application. There is error from X log:

```
$ cat ~/.xsession-errors 
[1404419782,000,xklavier_config_xkb.c:xkl_config_get_keyboard/]     Could not exec /nix/store/bm3mmwagznnc7xhn622vw5ag4cbpfy1f-xkeyboard-config-2.11/etc/X11/xkb/xkbcomp: 2
*** Error in `/nix/store/rivsxqbh7346v8cjqm0ssm039rs41ap1-xfce4-xkb-plugin-0.5.4.3/libexec/xfce4/panel-plugins/xfce4-xkb-plugin': free(): invalid pointer: 0x0000000000e94e02 ***
[1404419782,000,xklavier_config_xkb.c:xkl_config_get_keyboard/]     Could not open the temporary xkm file /tmp/fileURt5es
xfce4-panel-Message: Plugin xkb-plugin-16 has been automatically restarted after crash.
[1404419785,000,xklavier_config_xkb.c:xkl_config_get_keyboard/]     Could not exec /nix/store/bm3mmwagznnc7xhn622vw5ag4cbpfy1f-xkeyboard-config-2.11/etc/X11/xkb/xkbcomp: 2
```

I tried to install `xlibs.xkbcomp` package, but this did not helped.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3173
