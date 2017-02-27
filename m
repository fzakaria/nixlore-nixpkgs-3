From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] plasma5: 5.8.5 -> 5.8.6
Date: Mon, 27 Feb 2017 14:20:58 +0000
Message-ID: <23239.patch.1d14e19fd436@nixpkgs.nixlore.dev>
In-Reply-To: <23239@nixpkgs.nixlore.dev>
References: <23239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23239/commits/1d14e19fd436081f4568d3701ed53f0b4ab19261
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/fetch.sh     |   2 +-
 pkgs/desktops/plasma-5/khotkeys.nix |   8 -
 pkgs/desktops/plasma-5/srcs.nix     | 320 ++++++++++++++--------------
 3 files changed, 161 insertions(+), 169 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index 76f05bad0a77..7d127211956b 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( http://download.kde.org/stable/plasma/5.8.5/ -A '*.tar.xz' )
+WGET_ARGS=( http://download.kde.org/stable/plasma/5.8.6/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/khotkeys.nix b/pkgs/desktops/plasma-5/khotkeys.nix
index 5360f6cf0b7c..2b02e5916b9f 100644
--- a/pkgs/desktops/plasma-5/khotkeys.nix
+++ b/pkgs/desktops/plasma-5/khotkeys.nix
@@ -7,14 +7,6 @@
 plasmaPackage {
   name = "khotkeys";
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
-
-  patches = [
-    # Patch is in 5.9 and up.
-    (fetchpatch {
-      url = "https://cgit.kde.org/khotkeys.git/patch/?id=f8f7eaaf41e2b95ebfa4b2e35c6ee252524a471b";
-      sha256 = "1wxx3qv16jd623jh728xcda8i4y1daq25skwilhv4cfvqxyzk7nn";
-    })
-  ];
   propagatedBuildInputs = [
     kdelibs4support kglobalaccel ki18n kio plasma-framework plasma-workspace
     qtx11extras kcmutils kdbusaddons kxmlgui
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index 03ee867453b6..aaaea8708ae6 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -3,323 +3,323 @@
 
 {
   bluedevil = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/bluedevil-5.8.5.tar.xz";
-      sha256 = "07gj3m5f0rk26n0xm4yddsfny6l2sh0airm45hb33p7m5inaqzgv";
-      name = "bluedevil-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/bluedevil-5.8.6.tar.xz";
+      sha256 = "0qz9v5wrx72s3r1shi3m77931kl7sx7p89dk3h9w1hy61bx0azlj";
+      name = "bluedevil-5.8.6.tar.xz";
     };
   };
   breeze = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/breeze-5.8.5.tar.xz";
-      sha256 = "1gcns00iq7a5f1a0w6vf8zck669gzcd785fiybnvc6s6q8x4bp61";
-      name = "breeze-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/breeze-5.8.6.tar.xz";
+      sha256 = "16wxrmnlk359kapa6zj8hfcjjdffvmqc7ibzdxdd8xpdva01p7sm";
+      name = "breeze-5.8.6.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/breeze-grub-5.8.5.tar.xz";
-      sha256 = "12ynrxdfcraphbwv9yrfhvwf3xkzrw0raqvgi7ksz5cvh78kl5qf";
-      name = "breeze-grub-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/breeze-grub-5.8.6.tar.xz";
+      sha256 = "1ywlczid32a8z4rrjxc6c3b8q3l02a3b7scbxyljgfv7xzggj1fm";
+      name = "breeze-grub-5.8.6.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/breeze-gtk-5.8.5.tar.xz";
-      sha256 = "15dx5hl9w9fiash30vgkbww6h7hck0dr42hh8gzysn0xyf0fzpgd";
-      name = "breeze-gtk-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/breeze-gtk-5.8.6.tar.xz";
+      sha256 = "1ppxsf868d2v9kmdz18hnbdwwqbs0xhpn7pc3bdxxj4gk87dpxpl";
+      name = "breeze-gtk-5.8.6.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/breeze-plymouth-5.8.5.tar.xz";
-      sha256 = "1ryb2jrzw0bzpi7ig4h5k0i33d2qviqsjxw7mnqxcb9q49a4ziq1";
-      name = "breeze-plymouth-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/breeze-plymouth-5.8.6.tar.xz";
+      sha256 = "0cdrl0ri4b5zbld8wb3hkmsncac6qn3mswvb7zp63br3jiqfg7v8";
+      name = "breeze-plymouth-5.8.6.tar.xz";
     };
   };
   discover = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/discover-5.8.5.tar.xz";
-      sha256 = "0fr6mksqw46aghfzj78nlq3f89xd63vq2hr4c3gb4vkl5y8v08hg";
-      name = "discover-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/discover-5.8.6.tar.xz";
+      sha256 = "04smq3n0prs2bjq6sn5kd5mp4aay58nr2fg10yq39sgyp2qkls0r";
+      name = "discover-5.8.6.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/kactivitymanagerd-5.8.5.tar.xz";
-      sha256 = "07cqnbyznn5wy7vrqyid8h5ah7h3sb3pb30qlm83b4m29bkhggwh";
-      name = "kactivitymanagerd-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kactivitymanagerd-5.8.6.tar.xz";
+      sha256 = "0cxpf3aj22ap6m24gm1ybjykwv10ryqhpd4bv6wr748ckj5zsgh4";
+      name = "kactivitymanagerd-5.8.6.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/kde-cli-tools-5.8.5.tar.xz";
-      sha256 = "1ig9x5h9xkzis9izggkjpiiy4sm77pk347jdngx01qpacz68iyp7";
-      name = "kde-cli-tools-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kde-cli-tools-5.8.6.tar.xz";
+      sha256 = "08j6mpn6g4mrdwiljfm5rqvyfjgd3wd4kpwmpmvrprqrd755m0cs";
+      name = "kde-cli-tools-5.8.6.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/kdecoration-5.8.5.tar.xz";
-      sha256 = "1vhw57pj9i5224i9irk4qmingvkg5bip11vsqiwhmn5307bpnfiq";
-      name = "kdecoration-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kdecoration-5.8.6.tar.xz";
+      sha256 = "0nbh0phgfzc5j1l1adnq3gn5fkazgk2pg2iiqjkfbax6a7r9wwny";
+      name = "kdecoration-5.8.6.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/kde-gtk-config-5.8.5.tar.xz";
-      sha256 = "1j0mzmmdhqd3a8papps6cad0gqn081mc4kqzi2hjai7038l6951r";
-      name = "kde-gtk-config-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kde-gtk-config-5.8.6.tar.xz";
+      sha256 = "07in78awn7kqg47zbypj5lb2i9yibrmpzkljjy67wwcwax5zlm2d";
+      name = "kde-gtk-config-5.8.6.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/kdeplasma-addons-5.8.5.tar.xz";
-      sha256 = "181kagb4nbl9a7akk79slwkb7m2j4vyhabagih0z8l45wl5wrz9d";
-      name = "kdeplasma-addons-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kdeplasma-addons-5.8.6.tar.xz";
+      sha256 = "0yvh2n736apbfzqc5kdf3b0a9jyvlzcaamall1paa8jb8cg706px";
+      name = "kdeplasma-addons-5.8.6.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/kgamma5-5.8.5.tar.xz";
-      sha256 = "073z4w4i2hwsqqgxcfl0w8d57nhzc069h9zwp7fv93aaw4mgzci2";
-      name = "kgamma5-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kgamma5-5.8.6.tar.xz";
+      sha256 = "1kk9bygihnggm4kmgxf1bbd0wc92ijmzvm9k5cmkm3v0pc975viz";
+      name = "kgamma5-5.8.6.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/khotkeys-5.8.5.tar.xz";
-      sha256 = "1fh0z9vfb908nbwj3snkf9z55jbcb5id87k5sa0v8dhazmp91ylh";
-      name = "khotkeys-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/khotkeys-5.8.6.tar.xz";
+      sha256 = "0x6z025vzpccz0yql7nafcarq6rpw3p7d7wjffdck3lym8vkalxj";
+      name = "khotkeys-5.8.6.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/kinfocenter-5.8.5.tar.xz";
-      sha256 = "1fksnb9klbcrr9ly6dd2yx5y1ngcwcln43zykpc76pr4i49jpggp";
-      name = "kinfocenter-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kinfocenter-5.8.6.tar.xz";
+      sha256 = "1d8h5h01dy7s1yaapamcz4dzf0pjdykf7jn8y34hc0djxww29k4b";
+      name = "kinfocenter-5.8.6.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/kmenuedit-5.8.5.tar.xz";
-      sha256 = "1vq5f69w75lj81nz75db88lqxc4zvhicd5w7r6k7amggnwxm9f3m";
-      name = "kmenuedit-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kmenuedit-5.8.6.tar.xz";
+      sha256 = "0zvircfmggc4vwz6520i67s1yfv34zkx8ydj1vfhaabpsn7nqn1w";
+      name = "kmenuedit-5.8.6.tar.xz";
     };
   };
   kscreen = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/kscreen-5.8.5.tar.xz";
-      sha256 = "069x3vsfqirmq8r7yfa68srhjvygdwsxcj0b4vvb7zivs29zn1mh";
-      name = "kscreen-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kscreen-5.8.6.tar.xz";
+      sha256 = "15k8pm1k2ylxqb3x4b75zi68firsxq56qfn39xddxnzncbsqp54r";
+      name = "kscreen-5.8.6.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/kscreenlocker-5.8.5.tar.xz";
-      sha256 = "11b2v3chhk1ma5kjbmf35qahfr8gbaw78mcqs8vw5m9x74vlimkj";
-      name = "kscreenlocker-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kscreenlocker-5.8.6.tar.xz";
+      sha256 = "1cql5wq4zh8sdwlgwibnyyx169g79948nhdqslw08ddw61f9llgd";
+      name = "kscreenlocker-5.8.6.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/ksshaskpass-5.8.5.tar.xz";
-      sha256 = "1gr48f4akrn0yhlnjw4yaas6ah5z40fb8iz06gi1dzry5axfmaxh";
-      name = "ksshaskpass-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/ksshaskpass-5.8.6.tar.xz";
+      sha256 = "0y912dcvdx6gih0brnxnd3cysw0rj5pw7684xswaqz5i8iimw68g";
+      name = "ksshaskpass-5.8.6.tar.xz";
     };
   };
   ksysguard = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/ksysguard-5.8.5.tar.xz";
-      sha256 = "1gd81y2a459j5k1mpikfrvwcz7v09m526nrl7kpr4l4a1ps8zfy9";
-      name = "ksysguard-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/ksysguard-5.8.6.tar.xz";
+      sha256 = "0c0bxv5m0kziyqzwr6x46g4x2kahmq6n95kgcbihv74yvnn6v049";
+      name = "ksysguard-5.8.6.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/kwallet-pam-5.8.5.tar.xz";
-      sha256 = "0310vr3p9fxl3vwdgklk0acx6w31pcpq8mi9yldahg1mkjqf7l44";
-      name = "kwallet-pam-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kwallet-pam-5.8.6.tar.xz";
+      sha256 = "1ii1035w8xqvkbm0ckj5iq4qq7fnbix7vyvwmdjm8m4xm0rr7g33";
+      name = "kwallet-pam-5.8.6.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/kwayland-integration-5.8.5.tar.xz";
-      sha256 = "11f63mq7crsbrpdib16q8xg0hk8jr5x1cyv43q8qdqm0591cglli";
-      name = "kwayland-integration-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kwayland-integration-5.8.6.tar.xz";
+      sha256 = "0bd8hnqr6sqlzk0qrymk6jdxnl2niamb1a08m8d27qdybm0ga56v";
+      name = "kwayland-integration-5.8.6.tar.xz";
     };
   };
   kwin = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/kwin-5.8.5.tar.xz";
-      sha256 = "182z17d4sad9j15qagx9yz13wwzcyy6hlgpy5nlx6dlfcb8s00x7";
-      name = "kwin-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kwin-5.8.6.tar.xz";
+      sha256 = "1p9dgh6d25h41bgnx9jiyb9qg7jyc61kbzh9j9vy9j5kd97dsjg5";
+      name = "kwin-5.8.6.tar.xz";
     };
   };
   kwrited = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/kwrited-5.8.5.tar.xz";
-      sha256 = "1nsr244niyq2bk29s0cqq1p2qj0h1hx4nl13nc3x3aycfhfkjfkr";
-      name = "kwrited-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/kwrited-5.8.6.tar.xz";
+      sha256 = "08frbgzfzqhi4si3v024lx4dypxvm60mdz2xzyyx482iqjny97d5";
+      name = "kwrited-5.8.6.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/libkscreen-5.8.5.tar.xz";
-      sha256 = "1zj2nzyl0nmg5za3iwr4q4nzfv69f35f0394b6k0g3dgh1zxmby9";
-      name = "libkscreen-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/libkscreen-5.8.6.tar.xz";
+      sha256 = "0210lyvsk9wm7svj3bkaa9j0n57lfzs56jplasdqdia1450n7dmf";
+      name = "libkscreen-5.8.6.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/libksysguard-5.8.5.tar.xz";
-      sha256 = "1acp4kzdjhipsqw90n3rc1ydbkqhb12afwdsfl25fibv0c39avwp";
-      name = "libksysguard-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/libksysguard-5.8.6.tar.xz";
+      sha256 = "0i325hzl9zsknkr1dcdg64r4msrnvbb4b9rmjysygnpyll6n9bm8";
+      name = "libksysguard-5.8.6.tar.xz";
     };
   };
   milou = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/milou-5.8.5.tar.xz";
-      sha256 = "0lj5cb43jkqs8qg2acs39dkfwskbw135ap65vxiv27ivxscyvz3d";
-      name = "milou-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/milou-5.8.6.tar.xz";
+      sha256 = "00svi7f9pa1m6gxkkf8vngyf4jzv7k88pbcnlvik38zws17j4vbs";
+      name = "milou-5.8.6.tar.xz";
     };
   };
   oxygen = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/oxygen-5.8.5.tar.xz";
-      sha256 = "199jcn6qzyihxmw38b1cl0ah0rzn7f574khx72n9x5y9143p9lh7";
-      name = "oxygen-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/oxygen-5.8.6.tar.xz";
+      sha256 = "1dspmzjmymnnv6blz2sfw0ynpqbw6cqzvhlnmzakf3xq8jd99k0m";
+      name = "oxygen-5.8.6.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/plasma-desktop-5.8.5.tar.xz";
-      sha256 = "045990fvhqpwhfi6jqpkzhgbhc3lwvwhkia1y77m12n1djbynpnr";
-      name = "plasma-desktop-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-desktop-5.8.6.tar.xz";
+      sha256 = "10qz1r777wr8wdr5lb7fph8ny8sxbm9vlq6njpn9rxxwr0nhlp6y";
+      name = "plasma-desktop-5.8.6.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/plasma-integration-5.8.5.tar.xz";
-      sha256 = "1sm7027ywz8xxqfsjv6jvk8zx11kx83rx88bb8cy31qfjipsakfb";
-      name = "plasma-integration-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-integration-5.8.6.tar.xz";
+      sha256 = "0v07i95xxv5rp0lis2xm0p66qicbigqjlx3sxyvcj3llf73jpcnc";
+      name = "plasma-integration-5.8.6.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/plasma-nm-5.8.5.tar.xz";
-      sha256 = "1g1yyzc8y2hsgycficvavpl5yizd54ns93cdky9cgsrnxlkfwbvc";
-      name = "plasma-nm-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-nm-5.8.6.tar.xz";
+      sha256 = "162756r2rif415w8x6x67h8bwjvvmfv56s84p7a4k5zisyr1j678";
+      name = "plasma-nm-5.8.6.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/plasma-pa-5.8.5.tar.xz";
-      sha256 = "0vg1dyxfg8rxzyh0xnk41c95zp8rdbx1w462llrwchzp29p3xg1b";
-      name = "plasma-pa-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-pa-5.8.6.tar.xz";
+      sha256 = "173w2ks2nm4sp96vj3pkax1d8asshd9y39m5cwq8mgzgpz6ldjp8";
+      name = "plasma-pa-5.8.6.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/plasma-sdk-5.8.5.tar.xz";
-      sha256 = "13lyb5x4a8aq4fykvdv1137yvc4s4q31fdxhxppza1wkw8lvbvpd";
-      name = "plasma-sdk-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-sdk-5.8.6.tar.xz";
+      sha256 = "1vadfwv23r33f5byaf3zj8m12a84r4qk24ak7qyq869m9gznyw8r";
+      name = "plasma-sdk-5.8.6.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/plasma-tests-5.8.5.tar.xz";
-      sha256 = "0wgqyqlqygi3z0cccpfrpi259jp4yhh2g4x3mqcxisv58mbjrj1b";
-      name = "plasma-tests-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-tests-5.8.6.tar.xz";
+      sha256 = "0baqfn861jy7kmaqka79k6nkr7vivzymk8jy3glkh21rm4yl8gvh";
+      name = "plasma-tests-5.8.6.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/plasma-workspace-5.8.5.tar.xz";
-      sha256 = "18bf5wmyb198jnbpivjjwsk65sksrvzlvykx3mr3wvj30mr0f9bd";
-      name = "plasma-workspace-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-workspace-5.8.6.tar.xz";
+      sha256 = "14h1lmyyb4rxnww7vyn9wnsi56v9ydhpbwmk9sv3zj1k9igqpasi";
+      name = "plasma-workspace-5.8.6.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/plasma-workspace-wallpapers-5.8.5.tar.xz";
-      sha256 = "116s9qw888lbgxc9ggxf7fa99vggixr2ig1715xb5zmqm14yznyz";
-      name = "plasma-workspace-wallpapers-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/plasma-workspace-wallpapers-5.8.6.tar.xz";
+      sha256 = "11s2sc37xni78fyb0yvnhlkw6ahhx4pkynqr06bmd9vq6c3133id";
+      name = "plasma-workspace-wallpapers-5.8.6.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.8.5";
+    version = "1-5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/polkit-kde-agent-1-5.8.5.tar.xz";
-      sha256 = "1dwk848wljcd9bi0h58h0ljnjlz1qq50rd7i38f3cb848iipisw7";
-      name = "polkit-kde-agent-1-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/polkit-kde-agent-1-5.8.6.tar.xz";
+      sha256 = "10bglbr7svm9bfl4a5kfyvj5zpyk46hsyh2rq9z9qy9ds76fh9w2";
+      name = "polkit-kde-agent-1-5.8.6.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/powerdevil-5.8.5.tar.xz";
-      sha256 = "0lj7jcaqfsipiwi7x4q684p4pfsqzflvddr7hrhirfl1p62bc704";
-      name = "powerdevil-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/powerdevil-5.8.6.tar.xz";
+      sha256 = "0cmyx267z917qqpndpzqzlgzx1hf54430644rhr7cf9iqqilvnv4";
+      name = "powerdevil-5.8.6.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/sddm-kcm-5.8.5.tar.xz";
-      sha256 = "0dcvk3f3cqq4z5hc63ccpxyl3kknjvd8jsnx7r2hfrwsw0y90fqc";
-      name = "sddm-kcm-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/sddm-kcm-5.8.6.tar.xz";
+      sha256 = "0xd8137pb0409vfiwv5n1vzzwa1vcvf3rgc36fid5hnlrdc15ilc";
+      name = "sddm-kcm-5.8.6.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/systemsettings-5.8.5.tar.xz";
-      sha256 = "0pkwmgbjglbyc8i22hivh5gnaj742df3ff3f998k66k81mfjkwga";
-      name = "systemsettings-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/systemsettings-5.8.6.tar.xz";
+      sha256 = "1zy037pb8w9xbzg316hbqfmfm39aylqngb5v08yn5hcnvxcll71v";
+      name = "systemsettings-5.8.6.tar.xz";
     };
   };
   user-manager = {
-    version = "5.8.5";
+    version = "5.8.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.5/user-manager-5.8.5.tar.xz";
-      sha256 = "1ck8x860q3aqgbbgiwfdhs0i0bs2nhqqva19kl9x1b015p64gl5z";
-      name = "user-manager-5.8.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.6/user-manager-5.8.6.tar.xz";
+      sha256 = "1z0aj5cvl5rxikbbvrvg0dq6y68jxm34ssf3gvhkd0jqlyqdl7ip";
+      name = "user-manager-5.8.6.tar.xz";
     };
   };
 }
