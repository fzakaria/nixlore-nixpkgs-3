From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] Revert "plasma5: 5.8.6 -> 5.8.7"
Date: Fri, 23 Jun 2017 16:29:10 +0000
Message-ID: <26793.patch.2412cec456e4@nixpkgs.nixlore.dev>
In-Reply-To: <26793@nixpkgs.nixlore.dev>
References: <26793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26793/commits/2412cec456e48d97462c1046484cb3140f9046a2
X-GitHub-Login: hirnpfirsich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b1f8bd12d38fcf25533bb3765f8bea15ad2d0672.

Fixes #26080.

In this bugfix release, upstream has changed the Qt dependency requirement from
Qt 5.6 to Qt 5.7; such an update is not acceptable for an LTS release, so
updates to the Plasma desktop environment in NixOS are discontinued.
---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 320 ++++++++++++++++----------------
 2 files changed, 161 insertions(+), 161 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index 91c7d9512cc6..7d127211956b 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( http://download.kde.org/stable/plasma/5.8.7/ -A '*.tar.xz' )
+WGET_ARGS=( http://download.kde.org/stable/plasma/5.8.6/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index f8d4c82124d8..aaaea8708ae6 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -3,323 +3,323 @@
 
 {
   bluedevil = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/bluedevil-5.8.7.tar.xz";
-      sha256 = "10wv2kasjzcg891kwrq02kqz4n16vzmsqdqj8ivhqjhry8j9yd5z";
-      name = "bluedevil-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/bluedevil-5.8.6.tar.xz";
+      sha256 = "0qz9v5wrx72s3r1shi3m77931kl7sx7p89dk3h9w1hy61bx0azlj";
+      name = "bluedevil-5.8.6.tar.xz";
     };
   };
   breeze = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/breeze-5.8.7.tar.xz";
-      sha256 = "0mhwybf3jzwddipxxs3lfa0b0qv6cqn4h9hvfvzkmicf5n82xrmc";
-      name = "breeze-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/breeze-5.8.6.tar.xz";
+      sha256 = "16wxrmnlk359kapa6zj8hfcjjdffvmqc7ibzdxdd8xpdva01p7sm";
+      name = "breeze-5.8.6.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/breeze-grub-5.8.7.tar.xz";
-      sha256 = "1mzh3xl1n0spy06ga9d20qm5w2biji4xjfn2qizq5pjcx4l51laa";
-      name = "breeze-grub-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/breeze-grub-5.8.6.tar.xz";
+      sha256 = "1ywlczid32a8z4rrjxc6c3b8q3l02a3b7scbxyljgfv7xzggj1fm";
+      name = "breeze-grub-5.8.6.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/breeze-gtk-5.8.7.tar.xz";
-      sha256 = "0gkrwf227fqavdlkbxcwcvhq23f6zjpfb2marg48c9ygaajjn0vs";
-      name = "breeze-gtk-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/breeze-gtk-5.8.6.tar.xz";
+      sha256 = "1ppxsf868d2v9kmdz18hnbdwwqbs0xhpn7pc3bdxxj4gk87dpxpl";
+      name = "breeze-gtk-5.8.6.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/breeze-plymouth-5.8.7.tar.xz";
-      sha256 = "0pcx9ksyagra83sa7pb9v5rn9a9pwy9a299748rgq97sxddwss3w";
-      name = "breeze-plymouth-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/breeze-plymouth-5.8.6.tar.xz";
+      sha256 = "0cdrl0ri4b5zbld8wb3hkmsncac6qn3mswvb7zp63br3jiqfg7v8";
+      name = "breeze-plymouth-5.8.6.tar.xz";
     };
   };
   discover = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/discover-5.8.7.tar.xz";
-      sha256 = "0sxld3ylihlvrbs87fw0jawpmh54b2rvkib69ac8yy57wd6nk169";
-      name = "discover-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/discover-5.8.6.tar.xz";
+      sha256 = "04smq3n0prs2bjq6sn5kd5mp4aay58nr2fg10yq39sgyp2qkls0r";
+      name = "discover-5.8.6.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/kactivitymanagerd-5.8.7.tar.xz";
-      sha256 = "0skhfvmc3ibsb0lq10f8k7xzdigmi3dmiw4xhlzqa8zbzag64q35";
-      name = "kactivitymanagerd-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kactivitymanagerd-5.8.6.tar.xz";
+      sha256 = "0cxpf3aj22ap6m24gm1ybjykwv10ryqhpd4bv6wr748ckj5zsgh4";
+      name = "kactivitymanagerd-5.8.6.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/kde-cli-tools-5.8.7.tar.xz";
-      sha256 = "1rzbrnvxp3mvwagk9fpqqyxfhnn0d733hnfhcxh4dalvi8z2ab6b";
-      name = "kde-cli-tools-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kde-cli-tools-5.8.6.tar.xz";
+      sha256 = "08j6mpn6g4mrdwiljfm5rqvyfjgd3wd4kpwmpmvrprqrd755m0cs";
+      name = "kde-cli-tools-5.8.6.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/kdecoration-5.8.7.tar.xz";
-      sha256 = "1rzscs0pzcjvhwj2w3g6l8ld6w1pizbg7pvzgrslhw6hn47r8dip";
-      name = "kdecoration-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kdecoration-5.8.6.tar.xz";
+      sha256 = "0nbh0phgfzc5j1l1adnq3gn5fkazgk2pg2iiqjkfbax6a7r9wwny";
+      name = "kdecoration-5.8.6.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/kde-gtk-config-5.8.7.tar.xz";
-      sha256 = "0ind21q7v4f3313is15p5r647q043nmh19k0mh3b5adzyga3lb7r";
-      name = "kde-gtk-config-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kde-gtk-config-5.8.6.tar.xz";
+      sha256 = "07in78awn7kqg47zbypj5lb2i9yibrmpzkljjy67wwcwax5zlm2d";
+      name = "kde-gtk-config-5.8.6.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/kdeplasma-addons-5.8.7.tar.xz";
-      sha256 = "042w1z5x73znaw903dk207wdcn2cfgkkpv9ifrrxlzqrh7jjr81d";
-      name = "kdeplasma-addons-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kdeplasma-addons-5.8.6.tar.xz";
+      sha256 = "0yvh2n736apbfzqc5kdf3b0a9jyvlzcaamall1paa8jb8cg706px";
+      name = "kdeplasma-addons-5.8.6.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/kgamma5-5.8.7.tar.xz";
-      sha256 = "1sq3g5n69xvkgcn03ql7lb9ffz9nkp06cpbqq8cz815hdrq28766";
-      name = "kgamma5-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kgamma5-5.8.6.tar.xz";
+      sha256 = "1kk9bygihnggm4kmgxf1bbd0wc92ijmzvm9k5cmkm3v0pc975viz";
+      name = "kgamma5-5.8.6.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/khotkeys-5.8.7.tar.xz";
-      sha256 = "04r9n0qcanf4b0wil9cv392w8gqll0y4995iqkf1kbzm8qr3rc98";
-      name = "khotkeys-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/khotkeys-5.8.6.tar.xz";
+      sha256 = "0x6z025vzpccz0yql7nafcarq6rpw3p7d7wjffdck3lym8vkalxj";
+      name = "khotkeys-5.8.6.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/kinfocenter-5.8.7.tar.xz";
-      sha256 = "13zx8sd9hmmrash656yk4hlf547268x64246ccbi6n5l3wh46v4f";
-      name = "kinfocenter-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kinfocenter-5.8.6.tar.xz";
+      sha256 = "1d8h5h01dy7s1yaapamcz4dzf0pjdykf7jn8y34hc0djxww29k4b";
+      name = "kinfocenter-5.8.6.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/kmenuedit-5.8.7.tar.xz";
-      sha256 = "0mgh4535rk2xpckkpx37sylgrcq0hl4ajasgifjm0l6hmaknalhx";
-      name = "kmenuedit-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kmenuedit-5.8.6.tar.xz";
+      sha256 = "0zvircfmggc4vwz6520i67s1yfv34zkx8ydj1vfhaabpsn7nqn1w";
+      name = "kmenuedit-5.8.6.tar.xz";
     };
   };
   kscreen = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/kscreen-5.8.7.tar.xz";
-      sha256 = "0vmdjfsmm71kh61mpg6z0b1b5ich7flvfnkpxhdw1vfvkswhbz0g";
-      name = "kscreen-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kscreen-5.8.6.tar.xz";
+      sha256 = "15k8pm1k2ylxqb3x4b75zi68firsxq56qfn39xddxnzncbsqp54r";
+      name = "kscreen-5.8.6.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/kscreenlocker-5.8.7.tar.xz";
-      sha256 = "00yh53j7qfl7k201sczbinqhcrd3h9f8yl14mj2bmdsz9ai62z5w";
-      name = "kscreenlocker-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kscreenlocker-5.8.6.tar.xz";
+      sha256 = "1cql5wq4zh8sdwlgwibnyyx169g79948nhdqslw08ddw61f9llgd";
+      name = "kscreenlocker-5.8.6.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/ksshaskpass-5.8.7.tar.xz";
-      sha256 = "0zjg6x2bxyacnn62v7kzlj9031d7xj6m4jwyd1dczxsbffazr18x";
-      name = "ksshaskpass-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/ksshaskpass-5.8.6.tar.xz";
+      sha256 = "0y912dcvdx6gih0brnxnd3cysw0rj5pw7684xswaqz5i8iimw68g";
+      name = "ksshaskpass-5.8.6.tar.xz";
     };
   };
   ksysguard = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/ksysguard-5.8.7.tar.xz";
-      sha256 = "10200411inx87snl7lyymwyp4dr13g7w17b8gsqj456jr3rshsdb";
-      name = "ksysguard-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/ksysguard-5.8.6.tar.xz";
+      sha256 = "0c0bxv5m0kziyqzwr6x46g4x2kahmq6n95kgcbihv74yvnn6v049";
+      name = "ksysguard-5.8.6.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/kwallet-pam-5.8.7.tar.xz";
-      sha256 = "0nl3nyj3lp24gp45gj98hz9gdbnj4nw1gvsby1galmr7rb94vxsi";
-      name = "kwallet-pam-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kwallet-pam-5.8.6.tar.xz";
+      sha256 = "1ii1035w8xqvkbm0ckj5iq4qq7fnbix7vyvwmdjm8m4xm0rr7g33";
+      name = "kwallet-pam-5.8.6.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/kwayland-integration-5.8.7.tar.xz";
-      sha256 = "1flc5cjrsxlxxk25d0xskhjn8agllqm8caqd9f1m2w2yp3j84nkc";
-      name = "kwayland-integration-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kwayland-integration-5.8.6.tar.xz";
+      sha256 = "0bd8hnqr6sqlzk0qrymk6jdxnl2niamb1a08m8d27qdybm0ga56v";
+      name = "kwayland-integration-5.8.6.tar.xz";
     };
   };
   kwin = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/kwin-5.8.7.tar.xz";
-      sha256 = "16w73j451wdmda8s6rs7bwigsx6pynczblllbyyslmw7nri6n9k2";
-      name = "kwin-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kwin-5.8.6.tar.xz";
+      sha256 = "1p9dgh6d25h41bgnx9jiyb9qg7jyc61kbzh9j9vy9j5kd97dsjg5";
+      name = "kwin-5.8.6.tar.xz";
     };
   };
   kwrited = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/kwrited-5.8.7.tar.xz";
-      sha256 = "05yp45wrhzpw13vjd1kyavdvqbv71h08fl1s7qra4ph3bhp6cna9";
-      name = "kwrited-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kwrited-5.8.6.tar.xz";
+      sha256 = "08frbgzfzqhi4si3v024lx4dypxvm60mdz2xzyyx482iqjny97d5";
+      name = "kwrited-5.8.6.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/libkscreen-5.8.7.tar.xz";
-      sha256 = "0wy2lcvldqbgfjj0fl1i1h80j191kqdmhvqd69di0pmin13jx3lw";
-      name = "libkscreen-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/libkscreen-5.8.6.tar.xz";
+      sha256 = "0210lyvsk9wm7svj3bkaa9j0n57lfzs56jplasdqdia1450n7dmf";
+      name = "libkscreen-5.8.6.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/libksysguard-5.8.7.tar.xz";
-      sha256 = "18qvfvkqsk895isycb6hmj0wnf5ip5qz0q63cl58fnx49xdqclz3";
-      name = "libksysguard-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/libksysguard-5.8.6.tar.xz";
+      sha256 = "0i325hzl9zsknkr1dcdg64r4msrnvbb4b9rmjysygnpyll6n9bm8";
+      name = "libksysguard-5.8.6.tar.xz";
     };
   };
   milou = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/milou-5.8.7.tar.xz";
-      sha256 = "0vw2lag72mmrgjmm4w57f9mvkm9132n9dfy8r16n79bzfgj3030k";
-      name = "milou-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/milou-5.8.6.tar.xz";
+      sha256 = "00svi7f9pa1m6gxkkf8vngyf4jzv7k88pbcnlvik38zws17j4vbs";
+      name = "milou-5.8.6.tar.xz";
     };
   };
   oxygen = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/oxygen-5.8.7.tar.xz";
-      sha256 = "0fs52r3mi3d5iir0h48k0di9lmhd4qpbm02nwmqjc62hpilwysvb";
-      name = "oxygen-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/oxygen-5.8.6.tar.xz";
+      sha256 = "1dspmzjmymnnv6blz2sfw0ynpqbw6cqzvhlnmzakf3xq8jd99k0m";
+      name = "oxygen-5.8.6.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/plasma-desktop-5.8.7.tar.xz";
-      sha256 = "0l8wzc8c7rg2ayzk75ry37nm650g6ys1d5vpcis8hy0shky34sg8";
-      name = "plasma-desktop-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-desktop-5.8.6.tar.xz";
+      sha256 = "10qz1r777wr8wdr5lb7fph8ny8sxbm9vlq6njpn9rxxwr0nhlp6y";
+      name = "plasma-desktop-5.8.6.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/plasma-integration-5.8.7.tar.xz";
-      sha256 = "1rq7cyvzlyjlny3bzd88ndqc67bhbgyzzlnakbnbihxbfwwwp10m";
-      name = "plasma-integration-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-integration-5.8.6.tar.xz";
+      sha256 = "0v07i95xxv5rp0lis2xm0p66qicbigqjlx3sxyvcj3llf73jpcnc";
+      name = "plasma-integration-5.8.6.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/plasma-nm-5.8.7.tar.xz";
-      sha256 = "1laxpjki82ghzv20mr6b0lgc739440qjjnpwgqjmb6aw1dm7bwxw";
-      name = "plasma-nm-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-nm-5.8.6.tar.xz";
+      sha256 = "162756r2rif415w8x6x67h8bwjvvmfv56s84p7a4k5zisyr1j678";
+      name = "plasma-nm-5.8.6.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/plasma-pa-5.8.7.tar.xz";
-      sha256 = "01cxg8jhy0k8w8g693h29fz6mrqp8krb93hk524xiqc29i15gjw6";
-      name = "plasma-pa-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-pa-5.8.6.tar.xz";
+      sha256 = "173w2ks2nm4sp96vj3pkax1d8asshd9y39m5cwq8mgzgpz6ldjp8";
+      name = "plasma-pa-5.8.6.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/plasma-sdk-5.8.7.tar.xz";
-      sha256 = "07c4lwqfdvjy9rspzfpr57rh0ia096ka9jv6hils922nwl1lpfs4";
-      name = "plasma-sdk-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-sdk-5.8.6.tar.xz";
+      sha256 = "1vadfwv23r33f5byaf3zj8m12a84r4qk24ak7qyq869m9gznyw8r";
+      name = "plasma-sdk-5.8.6.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/plasma-tests-5.8.7.tar.xz";
-      sha256 = "09bj9d4m7qqwkjd5x1482xb0an4rp8i75mdx32i0j7jxg19pdm3g";
-      name = "plasma-tests-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-tests-5.8.6.tar.xz";
+      sha256 = "0baqfn861jy7kmaqka79k6nkr7vivzymk8jy3glkh21rm4yl8gvh";
+      name = "plasma-tests-5.8.6.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/plasma-workspace-5.8.7.tar.xz";
-      sha256 = "0pxbrz28njyh0mlzcriyl8arbka3k73zfxcapj61z805aj2zdc76";
-      name = "plasma-workspace-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-workspace-5.8.6.tar.xz";
+      sha256 = "14h1lmyyb4rxnww7vyn9wnsi56v9ydhpbwmk9sv3zj1k9igqpasi";
+      name = "plasma-workspace-5.8.6.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/plasma-workspace-wallpapers-5.8.7.tar.xz";
-      sha256 = "05n7gyyjj1lhkay129k0f5iy43m5w1608m8dzlr63af5m7f95jsr";
-      name = "plasma-workspace-wallpapers-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-workspace-wallpapers-5.8.6.tar.xz";
+      sha256 = "11s2sc37xni78fyb0yvnhlkw6ahhx4pkynqr06bmd9vq6c3133id";
+      name = "plasma-workspace-wallpapers-5.8.6.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.8.7";
+    version = "1-5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/polkit-kde-agent-1-5.8.7.tar.xz";
-      sha256 = "1labkd22324yhvy86gzrbwzsc2hc6y4zgb54lvy4y21n9nircifh";
-      name = "polkit-kde-agent-1-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/polkit-kde-agent-1-5.8.6.tar.xz";
+      sha256 = "10bglbr7svm9bfl4a5kfyvj5zpyk46hsyh2rq9z9qy9ds76fh9w2";
+      name = "polkit-kde-agent-1-5.8.6.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/powerdevil-5.8.7.tar.xz";
-      sha256 = "1kxazjip6sb8is305dj702n27jjrldg0dr3wlif5cq71yy5ysl9y";
-      name = "powerdevil-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/powerdevil-5.8.6.tar.xz";
+      sha256 = "0cmyx267z917qqpndpzqzlgzx1hf54430644rhr7cf9iqqilvnv4";
+      name = "powerdevil-5.8.6.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/sddm-kcm-5.8.7.tar.xz";
-      sha256 = "0yb33njqwbdaiyfdp0xd12829c2qa9c1xalpnh531p1rja8rmdss";
-      name = "sddm-kcm-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/sddm-kcm-5.8.6.tar.xz";
+      sha256 = "0xd8137pb0409vfiwv5n1vzzwa1vcvf3rgc36fid5hnlrdc15ilc";
+      name = "sddm-kcm-5.8.6.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/systemsettings-5.8.7.tar.xz";
-      sha256 = "1cv1vv7w7r81alp981bwjfs6q33lg8klgpkkg5wsbibxmgwwa22y";
-      name = "systemsettings-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/systemsettings-5.8.6.tar.xz";
+      sha256 = "1zy037pb8w9xbzg316hbqfmfm39aylqngb5v08yn5hcnvxcll71v";
+      name = "systemsettings-5.8.6.tar.xz";
     };
   };
   user-manager = {
-    version = "5.8.7";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.7/user-manager-5.8.7.tar.xz";
-      sha256 = "1p4sz1xqcddf8armcm8pvb40c88nz7xxkx26vd2l2c1ldkysnf9x";
-      name = "user-manager-5.8.7.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/user-manager-5.8.6.tar.xz";
+      sha256 = "1z0aj5cvl5rxikbbvrvg0dq6y68jxm34ssf3gvhkd0jqlyqdl7ip";
+      name = "user-manager-5.8.6.tar.xz";
     };
   };
 }
