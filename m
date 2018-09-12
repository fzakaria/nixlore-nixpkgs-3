From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Wed, 12 Sep 2018 11:37:46 +0000
Message-ID: <45950.c420616594@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-420616594
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more fixes:
- updated the flatpak patches so it builds now (haven't run the test)
- gnome-usage: added an unmerged patch that fixed the build with vala_42
- lightsoff: switched to meson
- `gnome-calendar` moved `meson_post_install.py`
- `libunique`: don't error on deprecrated-declarations

Remaining breakage:
- `gnome-photos` can't find gegl for some reason
- `folks` can't find `gee:
```
checking for gio-2.0 gee-0.8 vala bindings... configure: error: Package requirements were not met: gio-2.0
                             gee-0.8

error: Package `gee-0.8' not found in specified Vala API directories or GObject-Introspection GIR directories
```
- `gnome-panel` fails due to `clock-applet.c:44:10: fatal error: gio/gdesktopappinfo.h: No such file or directory`
- `anjuta` fails to find libgda for some reason
- evolution as mentioned above
