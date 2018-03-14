From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Wed, 14 Mar 2018 03:02:41 +0000
Message-ID: <36893.c372889275@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-372889275
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noting some things down as I look through the hydra failures :
- ~`gspell` require [`enchant-2`](https://nix-cache.s3.amazonaws.com/log/5rni1mdhilv1n2b5q33gzazfq5yn7jv5-gspell-1.8.0.drv), which is at `1.6.0` at the moment~
- ~`gtksourceview` has an outdated patch~
- ~`gnome-chess` needs meson~
- ~`gnome-color-manager` has outdated patch which are now upstream~
- ~`gnome-mines` needs meson~
- ~`gnome-system-monitor` fails like this~
 ```
make[2]: Entering directory '/build/gnome-system-monitor-3.28.0'
  GEN      gnome-system-monitor.desktop
  GEN      gnome-system-monitor-kde.desktop
  GEN      gnome-system-monitor.appdata.xml
  GEN      org.gnome.gnome-system-monitor.policy.in
  GEN      org.gnome.gnome-system-monitor.policy
/nix/store/mxjx0mml0ahhb4y2p20anqc6i7ms79xz-gettext-0.19.8/bin/msgfmt: cannot locate ITS rules for org.gnome.gnome-system-monitor.policy.in
```
- ~`gnome-keyring` now require [`openssh`](https://nix-cache.s3.amazonaws.com/log/b0aqcdflj85xiayi6k6hwys05lbc549x-gnome-keyring-3.28.0.1.drv)~
- `libgxps` is missing [libjpeg and lcms2](https://nix-cache.s3.amazonaws.com/log/zdzalya4yjbxbgd4wwaqhqypwmkjl3c7-libgxps-0.3.0.drv) on Darwin
- [`libgames-support` on darwin](https://nix-cache.s3.amazonaws.com/log/s48qkwxmmz3af9zlfr3wx5wvn9wdvbly-libgnome-games-support-1.4.0.drv)
