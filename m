From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdeApplications: 17.08.0 -> 17.08.1
Date: Fri, 08 Sep 2017 14:27:08 +0000
Message-ID: <29117.patch.e1ee06de1bc4@nixpkgs.nixlore.dev>
In-Reply-To: <29117@nixpkgs.nixlore.dev>
References: <29117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29117/commits/e1ee06de1bc4ba67bb0dcb76f7943541164c2be2
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/fetch.sh                |    2 +-
 pkgs/applications/kde/khelpcenter.nix         |    1 -
 .../kde/khelpcenter_kcoreaddons.patch         |   13 -
 pkgs/applications/kde/srcs.nix                | 2286 ++++++++---------
 4 files changed, 1144 insertions(+), 1158 deletions(-)
 delete mode 100644 pkgs/applications/kde/khelpcenter_kcoreaddons.patch

diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index c1b2c79c849c..11cbfcfe5388 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/applications/17.08.0/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/applications/17.08.1/ -A '*.tar.xz' )
diff --git a/pkgs/applications/kde/khelpcenter.nix b/pkgs/applications/kde/khelpcenter.nix
index eae151e12252..69b629bbeb90 100644
--- a/pkgs/applications/kde/khelpcenter.nix
+++ b/pkgs/applications/kde/khelpcenter.nix
@@ -12,5 +12,4 @@ mkDerivation {
     grantlee kcmutils kconfig kcoreaddons kdbusaddons kdelibs4support khtml
     ki18n kinit kservice xapian
   ];
-  patches = [ ./khelpcenter_kcoreaddons.patch ];
 }
diff --git a/pkgs/applications/kde/khelpcenter_kcoreaddons.patch b/pkgs/applications/kde/khelpcenter_kcoreaddons.patch
deleted file mode 100644
index c5380cb48e51..000000000000
--- a/pkgs/applications/kde/khelpcenter_kcoreaddons.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/searchhandlers/CMakeLists.txt b/searchhandlers/CMakeLists.txt
-index 298a32e..b9e06c6 100644
---- a/searchhandlers/CMakeLists.txt
-+++ b/searchhandlers/CMakeLists.txt
-@@ -16,7 +16,7 @@ set(khc_xapianindexer_SOURCES
- add_executable(khc_xapianindexer ${khc_xapianindexer_SOURCES})
- kde_target_enable_exceptions(khc_xapianindexer PRIVATE)
- ecm_mark_nongui_executable(khc_xapianindexer)
--target_link_libraries(khc_xapianindexer Qt5::Core KF5::Archive ${XAPIAN_LIBRARIES} ${LIBXML2_LIBRARIES})
-+target_link_libraries(khc_xapianindexer Qt5::Core KF5::Archive KF5::CoreAddons ${XAPIAN_LIBRARIES} ${LIBXML2_LIBRARIES})
- if (${KF5_VERSION} VERSION_GREATER 5.35.0)
-     # practically means >=5.36
-     target_link_libraries(khc_xapianindexer KF5::DocTools)
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index ad7a73588b0a..f7b5ca0b31a2 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -3,2235 +3,2235 @@
 
 {
   akonadi = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/akonadi-17.08.0.tar.xz";
-      sha256 = "00mj3gvlv1cgb7dxzjym87404laxsk7insykbb12zj4wlhzakznp";
-      name = "akonadi-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/akonadi-17.08.1.tar.xz";
+      sha256 = "1nhjhgpigi8bhavh609lxnr76w9c0j7017haiv6g6j6zd5h0pp6w";
+      name = "akonadi-17.08.1.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/akonadi-calendar-17.08.0.tar.xz";
-      sha256 = "0mv41pkn24rdbg5xyz7vxaihma02qry3sladgpffg27yw56xp5x4";
-      name = "akonadi-calendar-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/akonadi-calendar-17.08.1.tar.xz";
+      sha256 = "15ld1jn1962wc5ynf8cgg9z6bh7hvjcl4nv9fqaa5mwy4mik4a0z";
+      name = "akonadi-calendar-17.08.1.tar.xz";
     };
   };
   akonadi-calendar-tools = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/akonadi-calendar-tools-17.08.0.tar.xz";
-      sha256 = "1vzmdgbn6hjjv74837s18kfif7s2gak5jbag2l1kqdj9lgwi4lv0";
-      name = "akonadi-calendar-tools-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/akonadi-calendar-tools-17.08.1.tar.xz";
+      sha256 = "1y4r3y9gbc1zsip25pz47fxi9fw68fr6p18mljfkcg394sygvlcr";
+      name = "akonadi-calendar-tools-17.08.1.tar.xz";
+    };
+  };
+  akonadiconsole = {
+    version = "17.08.1";
+    src = fetchurl {
+      url = "${mirror}/stable/applications/17.08.1/src/akonadiconsole-17.08.1.tar.xz";
+      sha256 = "0xy8s23941rfh1yiz2c1v10m59jrd8hphzphckxa68zxb6cb7vws";
+      name = "akonadiconsole-17.08.1.tar.xz";
     };
   };
   akonadi-contacts = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/akonadi-contacts-17.08.0.tar.xz";
-      sha256 = "0j49zf83bfzrxygdg98cijjjva96niv24312ng7f8hckm369zc91";
-      name = "akonadi-contacts-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/akonadi-contacts-17.08.1.tar.xz";
+      sha256 = "0hgabjca3fzb8hlzhfi54la7rgh4gaii6i2j623birslzry3mkc9";
+      name = "akonadi-contacts-17.08.1.tar.xz";
     };
   };
   akonadi-import-wizard = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/akonadi-import-wizard-17.08.0.tar.xz";
-      sha256 = "0hhi8l94fariz6q2zazxsqnm08scfqsc3sm8azklj24gbz59qzzf";
-      name = "akonadi-import-wizard-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/akonadi-import-wizard-17.08.1.tar.xz";
+      sha256 = "1f7k592papppfqdhgpcpw03phhdlkp18cbap1ibvzywhg1dn2qmg";
+      name = "akonadi-import-wizard-17.08.1.tar.xz";
     };
   };
   akonadi-mime = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/akonadi-mime-17.08.0.tar.xz";
-      sha256 = "0lg0rqikgdbdvh44p52m7acw6ni5wi1rsgx93wn1nki4rhnsgndp";
-      name = "akonadi-mime-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/akonadi-mime-17.08.1.tar.xz";
+      sha256 = "1apl89r1mpj5byngzdibxr4whr0932zr3j2y51pynnmilgkmyg6v";
+      name = "akonadi-mime-17.08.1.tar.xz";
     };
   };
   akonadi-notes = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/akonadi-notes-17.08.0.tar.xz";
-      sha256 = "1d17403bhbh7nk73vcq86dilfancb31fdz2al6pr7xrkxm5nql0v";
-      name = "akonadi-notes-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/akonadi-notes-17.08.1.tar.xz";
+      sha256 = "1fgkipxhzj7c6ahdqhjii6ccxgn2qnn55jn64nrb36srmpnzrq7f";
+      name = "akonadi-notes-17.08.1.tar.xz";
     };
   };
   akonadi-search = {
-    version = "17.08.0";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/akonadi-search-17.08.0.tar.xz";
-      sha256 = "1i6v4mvm2g0v4kzbs6rla9gf16lswg4xghsam9k1cpqpakkaqf84";
-      name = "akonadi-search-17.08.0.tar.xz";
-    };
-  };
-  akonadiconsole = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/akonadiconsole-17.08.0.tar.xz";
-      sha256 = "0a0gvw6xn4wcl5hzxnv4170n1yq0ycmfs6nyff4x8fcj0ffl6rqv";
-      name = "akonadiconsole-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/akonadi-search-17.08.1.tar.xz";
+      sha256 = "1m119843brcjcymfcp9n7pfybqnw9ydhsm9ry5im52kci4rwsfhx";
+      name = "akonadi-search-17.08.1.tar.xz";
     };
   };
   akregator = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/akregator-17.08.0.tar.xz";
-      sha256 = "16ss44md7vnz6nclhza7ygvfaqr8dpd2lq1cz4szm0qwwiciwxkc";
-      name = "akregator-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/akregator-17.08.1.tar.xz";
+      sha256 = "02p1vlxm91pyqhhwg3ggik9c8xw5ayz1w7bqpxmcb81gff75ha77";
+      name = "akregator-17.08.1.tar.xz";
     };
   };
   analitza = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/analitza-17.08.0.tar.xz";
-      sha256 = "1qmh4xc912bw5m07pnqdp6pmjiba6mirlwhgbl6wqvzi97cjrsxq";
-      name = "analitza-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/analitza-17.08.1.tar.xz";
+      sha256 = "1kcyhim72g39ywq90hdd9ba6vwgq99xkbj82vbasy0il8xkkfcn4";
+      name = "analitza-17.08.1.tar.xz";
     };
   };
   ark = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ark-17.08.0.tar.xz";
-      sha256 = "1d3p4y1bchnqza2xxmd7z3ys66373mgvdr8xa5z2n2pq55qnvrx1";
-      name = "ark-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ark-17.08.1.tar.xz";
+      sha256 = "019gz57c46lh5wz84r0swhbx7ywgw8s7yc1f589xh4nz18i9xi69";
+      name = "ark-17.08.1.tar.xz";
     };
   };
   artikulate = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/artikulate-17.08.0.tar.xz";
-      sha256 = "0gybg5aw8gbrmfg46985p2xmdz624vjc6rkkh2f2dvrijx9z82sf";
-      name = "artikulate-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/artikulate-17.08.1.tar.xz";
+      sha256 = "1dgr9ww0pm6k0rhb3lkvr65jx6pnwsck1v3sfwpyyf8rrwixbvyk";
+      name = "artikulate-17.08.1.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/audiocd-kio-17.08.0.tar.xz";
-      sha256 = "05h1rp7f3jqx9jzn3x48sdd0ycb0ksflyy8ncy9bb72ky3j3f986";
-      name = "audiocd-kio-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/audiocd-kio-17.08.1.tar.xz";
+      sha256 = "1k987lxm5wl6prdvbxxby1ly9r2dq7r5dsfbpazm43fxpx0pqyik";
+      name = "audiocd-kio-17.08.1.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/baloo-widgets-17.08.0.tar.xz";
-      sha256 = "0z5lpmca6w691ckyhhr99ky0fjli7sk8riarhrr65hk6zyf3djmx";
-      name = "baloo-widgets-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/baloo-widgets-17.08.1.tar.xz";
+      sha256 = "19nij0hrcbcq4czxgh3l6gb25lkdi6j6sgmch24a8c7a106h0ips";
+      name = "baloo-widgets-17.08.1.tar.xz";
     };
   };
   blinken = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/blinken-17.08.0.tar.xz";
-      sha256 = "0p2yx91sggn908i24lqjkd5lw5djidwdfybf6dvdz916bv2ypf90";
-      name = "blinken-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/blinken-17.08.1.tar.xz";
+      sha256 = "1nwdmhsyq1yzlr17mn98np0d3zg3rjyxsmlc7lyv1kszckhmb7qq";
+      name = "blinken-17.08.1.tar.xz";
     };
   };
   blogilo = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/blogilo-17.08.0.tar.xz";
-      sha256 = "1dabq57krzjkrs5xpgarisik66n0cvk097y9szxbmw1ghmw871cf";
-      name = "blogilo-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/blogilo-17.08.1.tar.xz";
+      sha256 = "1c9dq7xwdwxwdch4ygyz7pds8q41xpb5661wa4alnpd06ra0bq0c";
+      name = "blogilo-17.08.1.tar.xz";
     };
   };
   bomber = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/bomber-17.08.0.tar.xz";
-      sha256 = "0ydg1is0ayscj275177ivkzqdhc1mkqwbjfq5wdwiqdmh4p2dgzh";
-      name = "bomber-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/bomber-17.08.1.tar.xz";
+      sha256 = "1pcva9rgmvvkbbabwiw3aqv0aq0w2s6vxrw0gfxh6plgs42hpb24";
+      name = "bomber-17.08.1.tar.xz";
     };
   };
   bovo = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/bovo-17.08.0.tar.xz";
-      sha256 = "1fl7cq27y3n0nzabh7xxwdipczww7pcck8nk2vrxzpnnwyzc4hjn";
-      name = "bovo-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/bovo-17.08.1.tar.xz";
+      sha256 = "0vn4q6qvig9rjq8ynwg53vzas8vxg0b55mvpg801ky6kp3ma3m6i";
+      name = "bovo-17.08.1.tar.xz";
     };
   };
   calendarsupport = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/calendarsupport-17.08.0.tar.xz";
-      sha256 = "01fw1ddd6xhv84557214ilj088cdczv26whl6q4wm7c4wyicrrxs";
-      name = "calendarsupport-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/calendarsupport-17.08.1.tar.xz";
+      sha256 = "1p1s5sn284j2lwzm09ifp6dj6gzg6p169hh7dv7k5bshi7kzf42v";
+      name = "calendarsupport-17.08.1.tar.xz";
     };
   };
   cantor = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/cantor-17.08.0.tar.xz";
-      sha256 = "0mv7qx5zam6mcri3j3jqci70bxxzrf3f7vdpmsmwcm2w0isv02x0";
-      name = "cantor-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/cantor-17.08.1.tar.xz";
+      sha256 = "1m6si2gy6n20z27sby7g7nqaxl067qpkj29l6b3qsyyx03w73n33";
+      name = "cantor-17.08.1.tar.xz";
     };
   };
   cervisia = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/cervisia-17.08.0.tar.xz";
-      sha256 = "0pz6qqq5nayw68z30gf0bxjm8lz0hn2cswvdyc0b505p2gkq1ika";
-      name = "cervisia-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/cervisia-17.08.1.tar.xz";
+      sha256 = "13p5gs2cg939mcnq2hvvncj8v7vr7pcklq932xhy4qfwhqbhkxp1";
+      name = "cervisia-17.08.1.tar.xz";
     };
   };
   dolphin = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/dolphin-17.08.0.tar.xz";
-      sha256 = "1fxga83magv47jpmrbcyyxblxyws0n6mp8vjv8pa5jzwywsxg09r";
-      name = "dolphin-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/dolphin-17.08.1.tar.xz";
+      sha256 = "04b9vq03m6s5mrv7q4na65kv9hpx7i4v45g6ls7pcyxi6ziszr3q";
+      name = "dolphin-17.08.1.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/dolphin-plugins-17.08.0.tar.xz";
-      sha256 = "1vb0flj4151d1h4x7rgfn79hcqk1pal9hxdi5wmkzjy3aj702gcc";
-      name = "dolphin-plugins-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/dolphin-plugins-17.08.1.tar.xz";
+      sha256 = "0vrs8yk2vqfbc79xjkj95zndyig2gz2b8aafs61q25b29lzilyq9";
+      name = "dolphin-plugins-17.08.1.tar.xz";
     };
   };
   dragon = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/dragon-17.08.0.tar.xz";
-      sha256 = "0h9ysyjpcj8hlsbp622dzpzjvilad1qrjflhmx71gaan2dyq0jd0";
-      name = "dragon-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/dragon-17.08.1.tar.xz";
+      sha256 = "143x7x07z5af0z7za8r3jiq5id33rmb62ygp84af905lm2gf2yk0";
+      name = "dragon-17.08.1.tar.xz";
     };
   };
   eventviews = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/eventviews-17.08.0.tar.xz";
-      sha256 = "166jsnyv3xwhli931xwh18cy6alkj7w2lc3bqzkch0bc4gd2w8ba";
-      name = "eventviews-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/eventviews-17.08.1.tar.xz";
+      sha256 = "1av86sbldkrgsdybxqzgda1pnd4y27ygxsibr76w6y8fnk66zrg7";
+      name = "eventviews-17.08.1.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ffmpegthumbs-17.08.0.tar.xz";
-      sha256 = "1771abzrfifvw2c34vl1j0xl5j9lv9q2cwfyan3bzviwyyca0gka";
-      name = "ffmpegthumbs-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ffmpegthumbs-17.08.1.tar.xz";
+      sha256 = "1lgi8rs3zbrwlcxbhq9qys8w0yh4f0rbalig0y020igbplkn9ccs";
+      name = "ffmpegthumbs-17.08.1.tar.xz";
     };
   };
   filelight = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/filelight-17.08.0.tar.xz";
-      sha256 = "1y6b705q04hjzdyy3k3dps9rgvaqlvy232f3m0qg1j9kjy0hs7kb";
-      name = "filelight-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/filelight-17.08.1.tar.xz";
+      sha256 = "0wi0j55z8h58slbq4hinhfycpjb69m5g4ilk0csjw8syxhmy1jhl";
+      name = "filelight-17.08.1.tar.xz";
     };
   };
   granatier = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/granatier-17.08.0.tar.xz";
-      sha256 = "1i55hqgn69c1y03wwnm360bmw3v0nsn5wi1nd4p5na4vxcr7ly03";
-      name = "granatier-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/granatier-17.08.1.tar.xz";
+      sha256 = "0panmz171ba3vfvdgjcwg1nxwv52qsh6qazagz7p5bv0hkf6y94n";
+      name = "granatier-17.08.1.tar.xz";
     };
   };
   grantlee-editor = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/grantlee-editor-17.08.0.tar.xz";
-      sha256 = "1kvkbjicfnl8r13gzlb85d4c4allz6257285rmm3anhp12k84z31";
-      name = "grantlee-editor-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/grantlee-editor-17.08.1.tar.xz";
+      sha256 = "0xpkip7cy6d318mh3l8014zdifhx3njx8vk2cr2f00bjvs879zfj";
+      name = "grantlee-editor-17.08.1.tar.xz";
     };
   };
   grantleetheme = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/grantleetheme-17.08.0.tar.xz";
-      sha256 = "04q29qvibxzxi9s9jldjvnx8x7x76ybcy7964im303zhcf3djmm5";
-      name = "grantleetheme-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/grantleetheme-17.08.1.tar.xz";
+      sha256 = "0l6ycr609wvxad1dwgy56blcnag5pr30gj59d5dcnq0iqcs9v5w9";
+      name = "grantleetheme-17.08.1.tar.xz";
     };
   };
   gwenview = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/gwenview-17.08.0.tar.xz";
-      sha256 = "1xqma79v0sd48fsslblqaw5rbz80p2qi9rmwgv4adr1cd4n69f5i";
-      name = "gwenview-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/gwenview-17.08.1.tar.xz";
+      sha256 = "1f5c78007sqy3iq0rx8cskma8rjzinaahy26r054l59gq6b0d3v7";
+      name = "gwenview-17.08.1.tar.xz";
     };
   };
   incidenceeditor = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/incidenceeditor-17.08.0.tar.xz";
-      sha256 = "0pl9qza8bmbr6f29iaq9afhr89nkap8yzf36qn0i0fvc2x1940wk";
-      name = "incidenceeditor-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/incidenceeditor-17.08.1.tar.xz";
+      sha256 = "0axwkhwqgmdnh9qn6j87j44x24vqb5bhch2pscrifdni05j99wzx";
+      name = "incidenceeditor-17.08.1.tar.xz";
     };
   };
   jovie = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/jovie-17.08.0.tar.xz";
-      sha256 = "1q8l5xm93x2kacz8ay2ra6jg0q24r22y8lxfpqzb8l8sz7gy81qa";
-      name = "jovie-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/jovie-17.08.1.tar.xz";
+      sha256 = "19zhm6iqq505bwdd6f57rkzc9fmqqmw60071n679khrcgmsyx7ac";
+      name = "jovie-17.08.1.tar.xz";
     };
   };
   juk = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/juk-17.08.0.tar.xz";
-      sha256 = "0dzhn7x4r32smfil8v5afrl4d3xlx0c23f21rbj8gnnbiz3033iw";
-      name = "juk-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/juk-17.08.1.tar.xz";
+      sha256 = "1r3igqgw2ani4500sndbqnxcbyjg8l0lcd0l0r6wmqs9cgf1w5d5";
+      name = "juk-17.08.1.tar.xz";
     };
   };
   k3b = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/k3b-17.08.0.tar.xz";
-      sha256 = "1n0jvvd414mmfpljj1ja2ik7hcf3ih6i5ghcsq6irq6ijxibrkdd";
-      name = "k3b-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/k3b-17.08.1.tar.xz";
+      sha256 = "1pv8fpalqr7fpcy7dypzjp91h82scvzfk5g0mpzjpqlmn99hgfj1";
+      name = "k3b-17.08.1.tar.xz";
     };
   };
   kaccessible = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kaccessible-17.08.0.tar.xz";
-      sha256 = "0xnlirxm5bp7wbvalml4z9l7yrnkxi7966dxb2a6n140xbnzy3f5";
-      name = "kaccessible-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kaccessible-17.08.1.tar.xz";
+      sha256 = "13j1c9l8qhll0a8fcny9nibr858w5cjpahccxgkh9v54iy3f243s";
+      name = "kaccessible-17.08.1.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kaccounts-integration-17.08.0.tar.xz";
-      sha256 = "181324pacp8nvnzyivwr657qi4jsbi5c1hv7yi5m9z0lw0b0h515";
-      name = "kaccounts-integration-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kaccounts-integration-17.08.1.tar.xz";
+      sha256 = "0y09hnjhxy7lnqjhz82z090wv3y5942xh1vhgyi5ac7pkgyzjh7m";
+      name = "kaccounts-integration-17.08.1.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kaccounts-providers-17.08.0.tar.xz";
-      sha256 = "1428vak366hkx54shpymsg6xk1f92hkz2hgbipim5rddgjqpa9w4";
-      name = "kaccounts-providers-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kaccounts-providers-17.08.1.tar.xz";
+      sha256 = "0dyrsvh98b75fxpap3x4vwvqx2dxyvcg4sfkic9sv137kwl8ihcp";
+      name = "kaccounts-providers-17.08.1.tar.xz";
     };
   };
   kaddressbook = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kaddressbook-17.08.0.tar.xz";
-      sha256 = "1m6k5gadrq5l6grw9y677360lxxcvz4axhr0rkpamvf0vy92iy8w";
-      name = "kaddressbook-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kaddressbook-17.08.1.tar.xz";
+      sha256 = "0qf3wfjgbzjxrvhnwa702yhp54m8f4wk8d67jsgrlpvq3lizrzrf";
+      name = "kaddressbook-17.08.1.tar.xz";
     };
   };
   kajongg = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kajongg-17.08.0.tar.xz";
-      sha256 = "0nf1p3gm9mq4szq49wmc39hjk52v4x5x7fn35sgmfi0dprz9i8y1";
-      name = "kajongg-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kajongg-17.08.1.tar.xz";
+      sha256 = "10bymw4bwqxjppvynwcx600ybr02kyd9m2ya0pi2208kj2s317m5";
+      name = "kajongg-17.08.1.tar.xz";
     };
   };
   kalarm = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kalarm-17.08.0.tar.xz";
-      sha256 = "1680i011p15pra6cb95icz788v7qivc3l8d9fngw9hg03i33y118";
-      name = "kalarm-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kalarm-17.08.1.tar.xz";
+      sha256 = "0nxkln40bwlfdn2fp5a2a55x40zakq5nrir9bi920jpp78ivx2mf";
+      name = "kalarm-17.08.1.tar.xz";
     };
   };
   kalarmcal = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kalarmcal-17.08.0.tar.xz";
-      sha256 = "0wwb2xx6avjaqkfsf2jnxbk31i4dss3j1gp1rjb608slq8kpwyy0";
-      name = "kalarmcal-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kalarmcal-17.08.1.tar.xz";
+      sha256 = "1dvv1rbh67c2vxcls8jv8chcgbp7q8c2jdjsr2cx2lmiasz0lqlf";
+      name = "kalarmcal-17.08.1.tar.xz";
     };
   };
   kalgebra = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kalgebra-17.08.0.tar.xz";
-      sha256 = "1i8b9cv1qv8vhfbx0qa3ka08qgyyp6h474v9x504ypsx8124f8g4";
-      name = "kalgebra-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kalgebra-17.08.1.tar.xz";
+      sha256 = "07l3gff8la0cjd3aszm2v0gykfb2ws6k5hix0ck9q62kz1h6zd8d";
+      name = "kalgebra-17.08.1.tar.xz";
     };
   };
   kalzium = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kalzium-17.08.0.tar.xz";
-      sha256 = "01xvnczj6dhjx37f2i1dil31zc5bff25p3i0mk01dgnvzcq7cflf";
-      name = "kalzium-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kalzium-17.08.1.tar.xz";
+      sha256 = "15rvpjni1a1fhr52awivzdc6v575510fs5mxxk05wqzsffa67i1f";
+      name = "kalzium-17.08.1.tar.xz";
     };
   };
   kamera = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kamera-17.08.0.tar.xz";
-      sha256 = "14krfdwraffbhsqhmi0h91mmpxx4952vbmilbp6955psz7cn8xyi";
-      name = "kamera-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kamera-17.08.1.tar.xz";
+      sha256 = "044mn0k18ffxhc9nnbpqhcjlzkj4657nxqwdfl65k689y1l2bff1";
+      name = "kamera-17.08.1.tar.xz";
     };
   };
   kanagram = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kanagram-17.08.0.tar.xz";
-      sha256 = "1szksc9w22dzkwhsgpbd5xrrg1iwn13wdcdhhc5g2mcx1xgwksr0";
-      name = "kanagram-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kanagram-17.08.1.tar.xz";
+      sha256 = "07gykmv9r1ikaw4l3zz27rc7a23q2nizszblm1ygv2nlyj6lilgf";
+      name = "kanagram-17.08.1.tar.xz";
     };
   };
   kapman = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kapman-17.08.0.tar.xz";
-      sha256 = "042lczwbcb7nrbw2wx486mg9qmlx1kcxjdwab10gmy0hvx83p0m3";
-      name = "kapman-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kapman-17.08.1.tar.xz";
+      sha256 = "1r7r13yfgf64jfarqjiirfbhmrg6d04ija5sgl8aiib8rwnbs2lb";
+      name = "kapman-17.08.1.tar.xz";
     };
   };
   kapptemplate = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kapptemplate-17.08.0.tar.xz";
-      sha256 = "1i2w06fb6i0b5yhawms9a0qmis1kz8hyyg8hhnfwcsb0frp4sp7s";
-      name = "kapptemplate-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kapptemplate-17.08.1.tar.xz";
+      sha256 = "0dcgsh4ns3749yybzz2jgdbjskxyzlnr2c0f5wzh9ilkz3yp7lq2";
+      name = "kapptemplate-17.08.1.tar.xz";
     };
   };
   kate = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kate-17.08.0.tar.xz";
-      sha256 = "0zb6w346y5lz4bfvgvnkr9x1vkv6nblc2lrdx103jwbjwb3kjnpj";
-      name = "kate-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kate-17.08.1.tar.xz";
+      sha256 = "0z71s9g66ivbchrd2ps3j16ickjnky7ws484y04akjjs7sryzd0l";
+      name = "kate-17.08.1.tar.xz";
     };
   };
   katomic = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/katomic-17.08.0.tar.xz";
-      sha256 = "0csnag857syf1966b8r1z8xhrcddy1r4qnk0lxgf326w1z33lyl3";
-      name = "katomic-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/katomic-17.08.1.tar.xz";
+      sha256 = "04k29x2hvcqc22cm763aflpwzb6gqqbnpd6dknd34985fqrrcdp4";
+      name = "katomic-17.08.1.tar.xz";
     };
   };
   kblackbox = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kblackbox-17.08.0.tar.xz";
-      sha256 = "10n6an0m5q11i8jlg1v3fz5ib8mhwifalhkj3syda4wjnc6i98g0";
-      name = "kblackbox-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kblackbox-17.08.1.tar.xz";
+      sha256 = "1n1rxh86qcaa8dm5qcs43pdxjndzssy4pdyn90anw6bqsw1mn7q0";
+      name = "kblackbox-17.08.1.tar.xz";
     };
   };
   kblocks = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kblocks-17.08.0.tar.xz";
-      sha256 = "0ahc5pyrhfx49pyyj5i7kp7jj5y9dkxd12xbrmv3hyqips1q83ds";
-      name = "kblocks-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kblocks-17.08.1.tar.xz";
+      sha256 = "0bx5j1kahyspbmrw2falkw037d1lkj6f1yppwdlh2l4zn7xbgx78";
+      name = "kblocks-17.08.1.tar.xz";
     };
   };
   kblog = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kblog-17.08.0.tar.xz";
-      sha256 = "0hspjg73yjqsxykc2spsva4bc33bn0rxbdjn33fhzyz31n2cv6km";
-      name = "kblog-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kblog-17.08.1.tar.xz";
+      sha256 = "0kdwv2ym3xba7n0qslrgdlmanw1zqanv5ycjnl54gf1xlbdwbpv2";
+      name = "kblog-17.08.1.tar.xz";
     };
   };
   kbounce = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kbounce-17.08.0.tar.xz";
-      sha256 = "0269mfnzkvf25j60hj1mpg1wsjd2a90llcqxfzc9bi3kfvg9k11f";
-      name = "kbounce-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kbounce-17.08.1.tar.xz";
+      sha256 = "0bl1pm8h547gwzx1pbc340711fp5scfa1dql7b1yjjpfg56flccm";
+      name = "kbounce-17.08.1.tar.xz";
     };
   };
   kbreakout = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kbreakout-17.08.0.tar.xz";
-      sha256 = "1vcknsahyaya6mk81mzbv56924k55yzhkfiv389bwj8gfg0983a0";
-      name = "kbreakout-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kbreakout-17.08.1.tar.xz";
+      sha256 = "021hzg4m6aqvvavdx63ydj2s71shml6x1rrd9lyyw23harh7402h";
+      name = "kbreakout-17.08.1.tar.xz";
     };
   };
   kbruch = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kbruch-17.08.0.tar.xz";
-      sha256 = "0gdz4ayk7bpc3w0pw8a4k742hxp7qh6a0j5b21qfhjzlhbpb4y4r";
-      name = "kbruch-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kbruch-17.08.1.tar.xz";
+      sha256 = "110iar2p5wlil4b8j5gw37mizajvhc9j7fww7dmvffq1yn4m5ac2";
+      name = "kbruch-17.08.1.tar.xz";
     };
   };
   kcachegrind = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kcachegrind-17.08.0.tar.xz";
-      sha256 = "0n0sj9vpawjanj92jkbkvb4njr6qy3v5j2npglg2skv1brqhn55h";
-      name = "kcachegrind-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kcachegrind-17.08.1.tar.xz";
+      sha256 = "0pgc00y7l98fws7qfc9i92a9mizgkkvap48pi12r9ajj5bhy792b";
+      name = "kcachegrind-17.08.1.tar.xz";
     };
   };
   kcalc = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kcalc-17.08.0.tar.xz";
-      sha256 = "03xiwv8c86p3s640a35021z5varqkfrgpkrlc5gyxd2nnjldy9ky";
-      name = "kcalc-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kcalc-17.08.1.tar.xz";
+      sha256 = "177mr533r71jpa64bvkbl349lkf2yzanrjh22d4rii7lqma63z4k";
+      name = "kcalc-17.08.1.tar.xz";
     };
   };
   kcalcore = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kcalcore-17.08.0.tar.xz";
-      sha256 = "1vpyzbv6lv29ihzwrwd0nsb9vmy6iswka244fixa278218g2lfix";
-      name = "kcalcore-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kcalcore-17.08.1.tar.xz";
+      sha256 = "084gj40lssh6lsjn7xpvzlhlfcc6vcdk6ygv47wvf8y0yipppspw";
+      name = "kcalcore-17.08.1.tar.xz";
     };
   };
   kcalutils = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kcalutils-17.08.0.tar.xz";
-      sha256 = "1s90arpxjnbzikpy1j1rcbvljcjgq5pgvmsr852r8qgw7s9dkpmh";
-      name = "kcalutils-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kcalutils-17.08.1.tar.xz";
+      sha256 = "04nn5lv2x15352p42589zyh1w2fxbijkq9wmbcr51fb4nphx007l";
+      name = "kcalutils-17.08.1.tar.xz";
     };
   };
   kcharselect = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kcharselect-17.08.0.tar.xz";
-      sha256 = "16hgzm3v84xkq4s68cpz73b4vgw1sarlgab0f2qkacvggpa0gkb6";
-      name = "kcharselect-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kcharselect-17.08.1.tar.xz";
+      sha256 = "1w6ydp7acf5ha0kag60m1anksj7fy2kk8bghpw14lv8bxzrjwdam";
+      name = "kcharselect-17.08.1.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kcolorchooser-17.08.0.tar.xz";
-      sha256 = "177v2wi0dwzydbi1xwqq34s38rlgqifirm6r4frbxzbxzi1bpvw0";
-      name = "kcolorchooser-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kcolorchooser-17.08.1.tar.xz";
+      sha256 = "1zmzd919crj25ngcv085pp4w213x4bra54npfw4z11cmc30zz57i";
+      name = "kcolorchooser-17.08.1.tar.xz";
     };
   };
   kcontacts = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kcontacts-17.08.0.tar.xz";
-      sha256 = "0852x0nindb8daczdhyiqahyqq0r60gmpyhsymccpz8jzirxlbfv";
-      name = "kcontacts-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kcontacts-17.08.1.tar.xz";
+      sha256 = "0iqpvsnwbnzczdcvbqlrgmx2czjqgl4ag4b09vhkj1s7gs8cracy";
+      name = "kcontacts-17.08.1.tar.xz";
     };
   };
   kcron = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kcron-17.08.0.tar.xz";
-      sha256 = "0fmzikk0zyhf41k7mxwyzlxr67jg3ffjj0jilskzdq6ffsnc7m08";
-      name = "kcron-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kcron-17.08.1.tar.xz";
+      sha256 = "0yzv068jsxyag68fix421z5qfvpxm1i9v1q3pw3ksvq07ai740f3";
+      name = "kcron-17.08.1.tar.xz";
     };
   };
   kdav = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdav-17.08.0.tar.xz";
-      sha256 = "066hhcf8n6wnm4f76f24xq9hy0x9771kvbmappaicwnlza71v0i1";
-      name = "kdav-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kdav-17.08.1.tar.xz";
+      sha256 = "1m9pcydg2fwz95mym7k7wdavbw4nz18ihhrhfmcda7m61x6y8z9q";
+      name = "kdav-17.08.1.tar.xz";
+    };
+  };
+  kdebugsettings = {
+    version = "17.08.1";
+    src = fetchurl {
+      url = "${mirror}/stable/applications/17.08.1/src/kdebugsettings-17.08.1.tar.xz";
+      sha256 = "0jxy68fs45hwkd3hjl5rknwznsihk0nszmskw3hy3y64p2vvvzyf";
+      name = "kdebugsettings-17.08.1.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-dev-scripts-17.08.0.tar.xz";
-      sha256 = "1skvgaj54a9apvwbjwpzvqyk1cqg3mf8p0h2fyp0k1i1f3ig8qrb";
-      name = "kde-dev-scripts-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-dev-scripts-17.08.1.tar.xz";
+      sha256 = "16dzmx80752n3wcg2dcwh4cc0mwxwckfbms134g83gwaix5wkyvd";
+      name = "kde-dev-scripts-17.08.1.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-dev-utils-17.08.0.tar.xz";
-      sha256 = "00xz7n5bjss2im106n7r8zncan9v1mxmlfl27if1wff0nflbnfcm";
-      name = "kde-dev-utils-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-dev-utils-17.08.1.tar.xz";
+      sha256 = "1lq8cya779667yjwinvx9xyfiq79p7m93m4r2zgd7r6fpakxdkch";
+      name = "kde-dev-utils-17.08.1.tar.xz";
+    };
+  };
+  kdeedu-data = {
+    version = "17.08.1";
+    src = fetchurl {
+      url = "${mirror}/stable/applications/17.08.1/src/kdeedu-data-17.08.1.tar.xz";
+      sha256 = "1fk2r2cib8gzk1ss5z6wxdwswl3f0hvwmxdgg0cs0j11gk1m0m6g";
+      name = "kdeedu-data-17.08.1.tar.xz";
+    };
+  };
+  kdegraphics-mobipocket = {
+    version = "17.08.1";
+    src = fetchurl {
+      url = "${mirror}/stable/applications/17.08.1/src/kdegraphics-mobipocket-17.08.1.tar.xz";
+      sha256 = "0y2yfcf2p864hzyxyxv65mkfl8qk08zh9pr24ycxfdl4g22pal6w";
+      name = "kdegraphics-mobipocket-17.08.1.tar.xz";
+    };
+  };
+  kdegraphics-thumbnailers = {
+    version = "17.08.1";
+    src = fetchurl {
+      url = "${mirror}/stable/applications/17.08.1/src/kdegraphics-thumbnailers-17.08.1.tar.xz";
+      sha256 = "1milas13wb958z2p39rm1353lqz9ibhnpwb8ffw6wy5qdbx4fr4q";
+      name = "kdegraphics-thumbnailers-17.08.1.tar.xz";
     };
   };
   kde-l10n-ar = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-ar-17.08.0.tar.xz";
-      sha256 = "0jp0zcc8m0zmi342y8656z6gw93drnripfj0qbkblqj7fmqbgjf4";
-      name = "kde-l10n-ar-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-ar-17.08.1.tar.xz";
+      sha256 = "03bj86is2a0srygmabxmwmdmqxwwxm06lh9a6g362dhglh4ypp67";
+      name = "kde-l10n-ar-17.08.1.tar.xz";
     };
   };
   kde-l10n-ast = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-ast-17.08.0.tar.xz";
-      sha256 = "03pzn3pa39350njjww36mk6l809bnx332v1y0hic0rrpbnscmbfk";
-      name = "kde-l10n-ast-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-ast-17.08.1.tar.xz";
+      sha256 = "0vsyv4g8ywpvcxh1hkhx1y8plx9k068fqrgvglv9gvsr86w57xn7";
+      name = "kde-l10n-ast-17.08.1.tar.xz";
     };
   };
   kde-l10n-bg = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-bg-17.08.0.tar.xz";
-      sha256 = "15a14mwyi29pc66mx02axsham6mgqw7bmd54rinhafhwcdsdyhia";
-      name = "kde-l10n-bg-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-bg-17.08.1.tar.xz";
+      sha256 = "0bz8ydq7i0q29znbia0fcw5y19cw9a5hxh2gh8s7v6pvniazlgfx";
+      name = "kde-l10n-bg-17.08.1.tar.xz";
     };
   };
   kde-l10n-bs = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-bs-17.08.0.tar.xz";
-      sha256 = "17irsp0zdk66k66rg2an3bdx38y8d64zijh4fm7kr0nx3vm1gzxp";
-      name = "kde-l10n-bs-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-bs-17.08.1.tar.xz";
+      sha256 = "19jjrwga6b5vn0g8m5mgp9kgn9173km6jmj92fl63w7lhd60pqyy";
+      name = "kde-l10n-bs-17.08.1.tar.xz";
     };
   };
   kde-l10n-ca = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-ca-17.08.0.tar.xz";
-      sha256 = "0yhr0yrxxbzkp2aby7kfkscf4rrk12myhqqvcy4v1acqywqn3zrs";
-      name = "kde-l10n-ca-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-ca-17.08.1.tar.xz";
+      sha256 = "1ldpsjaczqfczglfk2nib4kqkzi6z16mkyisx1byw3wxix7aqak5";
+      name = "kde-l10n-ca-17.08.1.tar.xz";
     };
   };
   kde-l10n-ca_valencia = {
-    version = "ca_valencia-17.08.0";
+    version = "ca_valencia-17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-ca@valencia-17.08.0.tar.xz";
-      sha256 = "0khslngsws4z0frc93w0yj3lgi9164j94pknwzhiq6h39bdy5jha";
-      name = "kde-l10n-ca_valencia-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-ca@valencia-17.08.1.tar.xz";
+      sha256 = "1dnvvc6jbwyvagy7ay3w1rdj82bx7zcc97i61drlv2cf1vgkmb4l";
+      name = "kde-l10n-ca_valencia-17.08.1.tar.xz";
     };
   };
   kde-l10n-cs = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-cs-17.08.0.tar.xz";
-      sha256 = "0ia1lysymd87z1a7hcg95v30q8gwlx1f2m5brkh1s1fdkl4hf7zc";
-      name = "kde-l10n-cs-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-cs-17.08.1.tar.xz";
+      sha256 = "0f9h5ln31395kgbqa8rj1sdkwjaczw4mvjlif9656xqglzw0dvs1";
+      name = "kde-l10n-cs-17.08.1.tar.xz";
     };
   };
   kde-l10n-da = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-da-17.08.0.tar.xz";
-      sha256 = "1fzmzhnsp6jfiahga685dnn8li24lhyq0pdvpbmx2fsq8izg449s";
-      name = "kde-l10n-da-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-da-17.08.1.tar.xz";
+      sha256 = "0rr0gmzfbdwnya9bipbymwqy6250zdi47chawi7j3vc4j11511g2";
+      name = "kde-l10n-da-17.08.1.tar.xz";
     };
   };
   kde-l10n-de = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-de-17.08.0.tar.xz";
-      sha256 = "1zaypk1y6bmpbrymds5iiq0gcc1fcja61fpm9iqc76s3x22walw3";
-      name = "kde-l10n-de-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-de-17.08.1.tar.xz";
+      sha256 = "08ad110q4k21j8mfzigjxxrlic2c6h0cxqiawbfswzc39r0vy0lb";
+      name = "kde-l10n-de-17.08.1.tar.xz";
     };
   };
   kde-l10n-el = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-el-17.08.0.tar.xz";
-      sha256 = "0440flgz1sfs8b8qrvzn2gh14z25pivvxgcv2kgsgb6lq9b98bhg";
-      name = "kde-l10n-el-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-el-17.08.1.tar.xz";
+      sha256 = "1m2f8rsygmyn05i3j5mnwnr7mm4jahy2yaphxv822g6i79iy3396";
+      name = "kde-l10n-el-17.08.1.tar.xz";
     };
   };
   kde-l10n-en_GB = {
-    version = "en_GB-17.08.0";
+    version = "en_GB-17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-en_GB-17.08.0.tar.xz";
-      sha256 = "1w11hbr3sdrr724qvfh15ppyg0r4003110v876xqy2f2d5z2v9mq";
-      name = "kde-l10n-en_GB-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-en_GB-17.08.1.tar.xz";
+      sha256 = "14ql8kd60c4svg3ar5n61g544in805xsyfk2bgals0m47fy3axyf";
+      name = "kde-l10n-en_GB-17.08.1.tar.xz";
     };
   };
   kde-l10n-eo = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-eo-17.08.0.tar.xz";
-      sha256 = "0w034zx2qmwimq5p8gr0dgh1d51bhwnqc1db9jszr0hv891fji8v";
-      name = "kde-l10n-eo-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-eo-17.08.1.tar.xz";
+      sha256 = "05lnk520hg9kxf6f92fn9avx4h29pjk4k8j7rsk4nwngvvygqjb6";
+      name = "kde-l10n-eo-17.08.1.tar.xz";
     };
   };
   kde-l10n-es = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-es-17.08.0.tar.xz";
-      sha256 = "1428jqjqmxh1fql39af52f0g8ha7jlnmkpkb45x9k95cfbm0hccn";
-      name = "kde-l10n-es-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-es-17.08.1.tar.xz";
+      sha256 = "1h2lzs1z5rcyg60f5d9jkxmdxwbhrdgbmib5h1nlz3f7jnrnpj86";
+      name = "kde-l10n-es-17.08.1.tar.xz";
     };
   };
   kde-l10n-et = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-et-17.08.0.tar.xz";
-      sha256 = "0iqs6636jfxyhdiifx9nzxg1z7z4rb9parj93njhb6x34kpa6b4v";
-      name = "kde-l10n-et-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-et-17.08.1.tar.xz";
+      sha256 = "0ifcsc6ic76gnbni0qm4yfcbhz4b3kww3rqly34hlrpzlwf52x5w";
+      name = "kde-l10n-et-17.08.1.tar.xz";
     };
   };
   kde-l10n-eu = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-eu-17.08.0.tar.xz";
-      sha256 = "1x3r1m0yivvasv7832v2my2nn8kgdfp8326dmjz1fcgs7cnnv4ab";
-      name = "kde-l10n-eu-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-eu-17.08.1.tar.xz";
+      sha256 = "1nxmy2bdlljjf4dqy1fsfx7iawak7nh4h3x5h72im2s49z4y01rl";
+      name = "kde-l10n-eu-17.08.1.tar.xz";
     };
   };
   kde-l10n-fa = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-fa-17.08.0.tar.xz";
-      sha256 = "1kaibymfrpa5c6pmq3rkxnnl532s19bg60nzq0iirn3n0kgplwy2";
-      name = "kde-l10n-fa-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-fa-17.08.1.tar.xz";
+      sha256 = "19x6zacpyc7gax1lrqls2cb9ax747ls6pm8046hcgdy2nb8byqmc";
+      name = "kde-l10n-fa-17.08.1.tar.xz";
     };
   };
   kde-l10n-fi = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-fi-17.08.0.tar.xz";
-      sha256 = "0yml2hpg0b48rknik9kfhdgn6znwjqxg43gaglglm79d68a7xdng";
-      name = "kde-l10n-fi-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-fi-17.08.1.tar.xz";
+      sha256 = "04cdsrjr9hnx1x3w4chjaq82varc24hl65kqiyf13nr3nvgx3xba";
+      name = "kde-l10n-fi-17.08.1.tar.xz";
     };
   };
   kde-l10n-fr = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-fr-17.08.0.tar.xz";
-      sha256 = "1r97zi8p1jha99r5k2qljrypmyzdrmpz0r60bv1b7nhx7m6ix503";
-      name = "kde-l10n-fr-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-fr-17.08.1.tar.xz";
+      sha256 = "0dqjr15sg42pp3balfvanl7169nsyqyr67pjw02xzbkskh61jihg";
+      name = "kde-l10n-fr-17.08.1.tar.xz";
     };
   };
   kde-l10n-ga = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-ga-17.08.0.tar.xz";
-      sha256 = "1y43njj4k79mzcvhg8ycr7641js698kda762jffdzfl2navx2f7r";
-      name = "kde-l10n-ga-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-ga-17.08.1.tar.xz";
+      sha256 = "0lbpbkip2fgml3jni4hllixpzaya5q5xcn3m674a7hs3y7gr35gs";
+      name = "kde-l10n-ga-17.08.1.tar.xz";
     };
   };
   kde-l10n-gl = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-gl-17.08.0.tar.xz";
-      sha256 = "053x6v84bpa8cnl6v95kfks7b914b9jy1wd41lyxd9a8z5nh04yp";
-      name = "kde-l10n-gl-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-gl-17.08.1.tar.xz";
+      sha256 = "1bbg7ya85phzxw3rcc2k04rc4axridcqdrkh719ivp7p46m47j28";
+      name = "kde-l10n-gl-17.08.1.tar.xz";
     };
   };
   kde-l10n-he = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-he-17.08.0.tar.xz";
-      sha256 = "08fq8v7af2j2iqnwja3pznklizxib7v4zs22i359iql05iayd0wy";
-      name = "kde-l10n-he-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-he-17.08.1.tar.xz";
+      sha256 = "1h4lzv2i37l2w8af5w2dxan9zancqbqbcvhc5lkngnq2mvlqhwax";
+      name = "kde-l10n-he-17.08.1.tar.xz";
     };
   };
   kde-l10n-hi = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-hi-17.08.0.tar.xz";
-      sha256 = "0zizfvwiwix937iczh186w42ydsvyp3h4pyk2r05ds4hbz6jw4yd";
-      name = "kde-l10n-hi-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-hi-17.08.1.tar.xz";
+      sha256 = "0zjbchy072gbslmvi894jqa5vlh4brxkqdk5n3b7nh8003f7kvdl";
+      name = "kde-l10n-hi-17.08.1.tar.xz";
     };
   };
   kde-l10n-hr = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-hr-17.08.0.tar.xz";
-      sha256 = "18fdby0dpgymrya63cks23k5nq4ni9n7nymvx65z7bn8h7r8cbmc";
-      name = "kde-l10n-hr-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-hr-17.08.1.tar.xz";
+      sha256 = "1k4zzn0cwqp6syr82nij26pnhhjiq39pd03lj1m7r83ylmywivxv";
+      name = "kde-l10n-hr-17.08.1.tar.xz";
     };
   };
   kde-l10n-hu = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-hu-17.08.0.tar.xz";
-      sha256 = "1gcqmf4vbmwah8yi78inb9miirs13r80wjfif5c8vblhvdmlbrc1";
-      name = "kde-l10n-hu-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-hu-17.08.1.tar.xz";
+      sha256 = "1jj20ggv96lsfl1vc7gsv3vxwb3swj2bd1v8hyaycc86bw51qfcs";
+      name = "kde-l10n-hu-17.08.1.tar.xz";
     };
   };
   kde-l10n-ia = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-ia-17.08.0.tar.xz";
-      sha256 = "11ljcxwsq09885rdd3kszfchjdi4g3359b88rfsq4dn11bnmm50s";
-      name = "kde-l10n-ia-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-ia-17.08.1.tar.xz";
+      sha256 = "0b0mp1jdbbarqd3ajc0fmjpq01y3yw37dd0ihs0r9l2v6s1ivrx2";
+      name = "kde-l10n-ia-17.08.1.tar.xz";
     };
   };
   kde-l10n-id = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-id-17.08.0.tar.xz";
-      sha256 = "005563k8bdqzyhm3l231vlc96iwc4sg9f0932y9w1nmlxkh0n02f";
-      name = "kde-l10n-id-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-id-17.08.1.tar.xz";
+      sha256 = "1hdw5cgwmsp6d36jg9a7gnhiywzavrjs644w5gcw8ab2w5kzi725";
+      name = "kde-l10n-id-17.08.1.tar.xz";
     };
   };
   kde-l10n-is = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-is-17.08.0.tar.xz";
-      sha256 = "143zja0j77lgmkb34lycrdzkpsffzljmlmmiaisjpb1bj664sk9d";
-      name = "kde-l10n-is-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-is-17.08.1.tar.xz";
+      sha256 = "0p9q8p3rffc79p25frgzk3jykwga3cxcc4icx29672bcy5ri6d3a";
+      name = "kde-l10n-is-17.08.1.tar.xz";
     };
   };
   kde-l10n-it = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-it-17.08.0.tar.xz";
-      sha256 = "0ppd16w8zdpslz8p6yrhw4dl7pm0i3a6wpin3kvqxaxd87vxzzvb";
-      name = "kde-l10n-it-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-it-17.08.1.tar.xz";
+      sha256 = "1af31vfg6q30rgqfcpmjyk32rlz661azi9r205bbv45nagw5aiyz";
+      name = "kde-l10n-it-17.08.1.tar.xz";
     };
   };
   kde-l10n-ja = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-ja-17.08.0.tar.xz";
-      sha256 = "0qq88f5gm3ifw1l5m2xq8x6ajqj6ngfpydbrz5ry62nz8mi0w1i0";
-      name = "kde-l10n-ja-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-ja-17.08.1.tar.xz";
+      sha256 = "1273rm1m3ap8psf8qrvvdw7yh4bn0d90mgi02dk7vqx30j8vk2sx";
+      name = "kde-l10n-ja-17.08.1.tar.xz";
     };
   };
   kde-l10n-kk = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-kk-17.08.0.tar.xz";
-      sha256 = "0w953g4hvhisawb3423c9dd1vin8zxk3643ilkrf3mlkx972ib5m";
-      name = "kde-l10n-kk-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-kk-17.08.1.tar.xz";
+      sha256 = "15wkhp673bfs23rxw8wa2q3z0gqm1wblaca0azhmy4fyhgwqaciz";
+      name = "kde-l10n-kk-17.08.1.tar.xz";
     };
   };
   kde-l10n-km = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-km-17.08.0.tar.xz";
-      sha256 = "1xhmmnxsd0lcr68zz5x68cs4gxxlxm71p30zj3cm188dq756c9a9";
-      name = "kde-l10n-km-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-km-17.08.1.tar.xz";
+      sha256 = "1c6bvy3fifdm1azqzdxbwb71pzlp90wn6k981c1ny2cpcmiwd4ps";
+      name = "kde-l10n-km-17.08.1.tar.xz";
     };
   };
   kde-l10n-ko = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-ko-17.08.0.tar.xz";
-      sha256 = "1c6arfbp06kmapxp8ass37sb250pbsvfhwjqn57yaya0hvf3my82";
-      name = "kde-l10n-ko-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-ko-17.08.1.tar.xz";
+      sha256 = "0wxnjjdlngpva34izxq7syga4gyfj2jyf1npayzq3ii0hzjarmrq";
+      name = "kde-l10n-ko-17.08.1.tar.xz";
     };
   };
   kde-l10n-lt = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-lt-17.08.0.tar.xz";
-      sha256 = "09cidww52igwav358a1f1gm7djcrpnl7d3wc11w2v7hn76cabjmx";
-      name = "kde-l10n-lt-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-lt-17.08.1.tar.xz";
+      sha256 = "02571m0mnhryy3zggy2bzc2k3q2dqc8kwn49332jsvbmsbkznk6a";
+      name = "kde-l10n-lt-17.08.1.tar.xz";
     };
   };
   kde-l10n-lv = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-lv-17.08.0.tar.xz";
-      sha256 = "148sfbalalp3calzgl4kga1bcj1sqgkwdgx07bsqza9q142z5xjs";
-      name = "kde-l10n-lv-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-lv-17.08.1.tar.xz";
+      sha256 = "17xhsgqb56al5zyvhllqfnm118fimnchd037649nnkddfpl95wwi";
+      name = "kde-l10n-lv-17.08.1.tar.xz";
     };
   };
   kde-l10n-mr = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-mr-17.08.0.tar.xz";
-      sha256 = "1m8la1a1fyfm5k732hnm3ybxqmah7mdf6f3nhxisr3c2h3gxqysk";
-      name = "kde-l10n-mr-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-mr-17.08.1.tar.xz";
+      sha256 = "0p8ynpc1ryksb97zl50i23rknsr70p124wpxmr6i1i7aq8jagcqc";
+      name = "kde-l10n-mr-17.08.1.tar.xz";
     };
   };
   kde-l10n-nb = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-nb-17.08.0.tar.xz";
-      sha256 = "13r7dzwbr1qggwbh4lbb45xy7qck04waxjsaj66d5zv7gw9hc2gp";
-      name = "kde-l10n-nb-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-nb-17.08.1.tar.xz";
+      sha256 = "1ikh6fpj5lw4bfpmh8ln1v3mvmd9k55jz3v67ncrfyflljvwv6v7";
+      name = "kde-l10n-nb-17.08.1.tar.xz";
     };
   };
   kde-l10n-nds = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-nds-17.08.0.tar.xz";
-      sha256 = "19mrs2l6z6ypr1h4ppw0v588hj46nngzanlq5rcznimf9v1b4jwr";
-      name = "kde-l10n-nds-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-nds-17.08.1.tar.xz";
+      sha256 = "0g7da58vazj1ckw336hgp7zlp6ra31xdjp0zx6hmwcxjv9as9scy";
+      name = "kde-l10n-nds-17.08.1.tar.xz";
     };
   };
   kde-l10n-nl = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-nl-17.08.0.tar.xz";
-      sha256 = "1lvqjgjk2qfbvlkjyp0pkdp015dcxmc4db0zy077fy1vbrcclj54";
-      name = "kde-l10n-nl-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-nl-17.08.1.tar.xz";
+      sha256 = "0d059nb4qifpm4bx0akmxn0x9bx6cs5218yh9prqn9wpzaa96vf5";
+      name = "kde-l10n-nl-17.08.1.tar.xz";
     };
   };
   kde-l10n-nn = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-nn-17.08.0.tar.xz";
-      sha256 = "1vk504hjrai30rbr7v9fkyf8yj4ms33ck7c32xk5jxq0avd3yyj7";
-      name = "kde-l10n-nn-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-nn-17.08.1.tar.xz";
+      sha256 = "034570iymirny6di77gxck3j0b1n11v07kj7k80h03smq2gkb6rh";
+      name = "kde-l10n-nn-17.08.1.tar.xz";
     };
   };
   kde-l10n-pa = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-pa-17.08.0.tar.xz";
-      sha256 = "0vh52aqbd66mrb492d2h8gihbs6wql6q0yjvk0ixhhi2b9cykzi0";
-      name = "kde-l10n-pa-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-pa-17.08.1.tar.xz";
+      sha256 = "10872cgamrm39xk5kr4qd5ddzpfpgra1rysj7raw9hr5fw0h5jqx";
+      name = "kde-l10n-pa-17.08.1.tar.xz";
     };
   };
   kde-l10n-pl = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-pl-17.08.0.tar.xz";
-      sha256 = "1mfjjvm41cd4z1bvnrhpjbwcp2czw70mp3p3snyb7397d2c786f1";
-      name = "kde-l10n-pl-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-pl-17.08.1.tar.xz";
+      sha256 = "0bvp9mcny4zbcq1pi2d33s0fkdpblg1qrizi3v3jhzmxx1i7hr3w";
+      name = "kde-l10n-pl-17.08.1.tar.xz";
     };
   };
   kde-l10n-pt = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-pt-17.08.0.tar.xz";
-      sha256 = "1z44l4qa8ks9r7bwa7dgp43nlcymkdkz31jl7qvgy8c8lil8a6vy";
-      name = "kde-l10n-pt-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-pt-17.08.1.tar.xz";
+      sha256 = "0m61a31iqzwk8wj40rjnx9i662mk3n9q21vh22p7ak9kf9r9kfhv";
+      name = "kde-l10n-pt-17.08.1.tar.xz";
     };
   };
   kde-l10n-pt_BR = {
-    version = "pt_BR-17.08.0";
+    version = "pt_BR-17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-pt_BR-17.08.0.tar.xz";
-      sha256 = "1hgbw89f7slscc7cgfsxdk0l3y5szsqsidq9grj0j4v2v1qfy320";
-      name = "kde-l10n-pt_BR-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-pt_BR-17.08.1.tar.xz";
+      sha256 = "1kh7rrpx5idnkpd8j89gxkm33kjz808mvb0d6i39lsv8nqk8ifq8";
+      name = "kde-l10n-pt_BR-17.08.1.tar.xz";
     };
   };
   kde-l10n-ro = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-ro-17.08.0.tar.xz";
-      sha256 = "0y3mpa1jckzl76yz3fal05dprpmch0m7y03q83yzgb6xdr021bds";
-      name = "kde-l10n-ro-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-ro-17.08.1.tar.xz";
+      sha256 = "04b9bjz9nprhiki00b4yffd27dk1vjz6ddjw6bh6bxrzmzg2cgbc";
+      name = "kde-l10n-ro-17.08.1.tar.xz";
     };
   };
   kde-l10n-ru = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-ru-17.08.0.tar.xz";
-      sha256 = "0ixs6n9jz2i570i5qfd36pjg8jldlgsrwbdb8n82h9c9mjyc7if9";
-      name = "kde-l10n-ru-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-ru-17.08.1.tar.xz";
+      sha256 = "04zx9xf1ca2pl75rbkcr7fa6sy3kmzdgc626wygqg0s4bi3rlsh2";
+      name = "kde-l10n-ru-17.08.1.tar.xz";
     };
   };
   kde-l10n-sk = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-sk-17.08.0.tar.xz";
-      sha256 = "0g60hxlbck1rjjmwx0wvxzzgqjmi6wc1n5s6i2230150apas9dh1";
-      name = "kde-l10n-sk-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-sk-17.08.1.tar.xz";
+      sha256 = "0q4ykign8mifwfwv56p3ac7bn3ywc9anj43f8n08c7bma4idxv01";
+      name = "kde-l10n-sk-17.08.1.tar.xz";
     };
   };
   kde-l10n-sl = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-sl-17.08.0.tar.xz";
-      sha256 = "0vs0kvyxb5yc0qwsdf9rg49gvzd5mwd9bag5mvwp4hcrcn3i7db0";
-      name = "kde-l10n-sl-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-sl-17.08.1.tar.xz";
+      sha256 = "13mb62fjlpbhyv485rp1f5xgdfqdkq3vm2qq82rbw4jdw140ck08";
+      name = "kde-l10n-sl-17.08.1.tar.xz";
     };
   };
   kde-l10n-sr = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-sr-17.08.0.tar.xz";
-      sha256 = "0wq1n8ygcz1jpxi3qf0q9qj07vb1p4agn1hjfyy4bjzm3kdy2jkw";
-      name = "kde-l10n-sr-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-sr-17.08.1.tar.xz";
+      sha256 = "0xc6pgbm3rqn5g824pzfv0cxas6anb3glm11zhk9qhj24ig1zd5c";
+      name = "kde-l10n-sr-17.08.1.tar.xz";
     };
   };
   kde-l10n-sv = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-sv-17.08.0.tar.xz";
-      sha256 = "09h9d65idax2d10gzwrff96a2si1anc827j2b9r1d559gx9imy0w";
-      name = "kde-l10n-sv-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-sv-17.08.1.tar.xz";
+      sha256 = "0p067wi30d7vgxsv345vv0f01qbchnffamv4pjv8sfscbcmih9c6";
+      name = "kde-l10n-sv-17.08.1.tar.xz";
     };
   };
   kde-l10n-tr = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-tr-17.08.0.tar.xz";
-      sha256 = "1dg4l6cy2qn9zvspwf7hfn2p0aad3x3zq0jhipdh4n00gykwh3sm";
-      name = "kde-l10n-tr-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-tr-17.08.1.tar.xz";
+      sha256 = "15x2r21810mndzzqx5cz1z6a6g7czmp2wiw8hw89g6nigq3qvacx";
+      name = "kde-l10n-tr-17.08.1.tar.xz";
     };
   };
   kde-l10n-ug = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-ug-17.08.0.tar.xz";
-      sha256 = "00732l2qisn2kaal3k19f6bnf8ynxalfvmazapbcn3hbcig8cyi5";
-      name = "kde-l10n-ug-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-ug-17.08.1.tar.xz";
+      sha256 = "1bpd63jv8dlikg3589in5h11ydkpwp5mq69vlam9z68bmbl5sy5w";
+      name = "kde-l10n-ug-17.08.1.tar.xz";
     };
   };
   kde-l10n-uk = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-uk-17.08.0.tar.xz";
-      sha256 = "10jrvzy4kfbcn0vcbyir967vhbmk05kzjc7sydx3mg98b0j6qicz";
-      name = "kde-l10n-uk-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-uk-17.08.1.tar.xz";
+      sha256 = "1yaynm508g03gn896q3zrw8y5rn4l7m8a2x2skwyjzfxy8pk4az9";
+      name = "kde-l10n-uk-17.08.1.tar.xz";
     };
   };
   kde-l10n-wa = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-wa-17.08.0.tar.xz";
-      sha256 = "0p595ra21jn72r46haiwi4h8a3gia96qv0lsdfsi8s6lyqqca0i1";
-      name = "kde-l10n-wa-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-wa-17.08.1.tar.xz";
+      sha256 = "0247pwdizs31jhrjx6kfydgkr2ghqnqsdza10a7mggz825mgg2hv";
+      name = "kde-l10n-wa-17.08.1.tar.xz";
     };
   };
   kde-l10n-zh_CN = {
-    version = "zh_CN-17.08.0";
+    version = "zh_CN-17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-zh_CN-17.08.0.tar.xz";
-      sha256 = "08fxsafnmzizfhr2i63p41jgkjgnkrb07s6mpdrxklkhafl8bmg8";
-      name = "kde-l10n-zh_CN-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-zh_CN-17.08.1.tar.xz";
+      sha256 = "0a58ikf8pkxhqr25cy04s5hwhdkp81y3304wa6xcni2k5vlzca9f";
+      name = "kde-l10n-zh_CN-17.08.1.tar.xz";
     };
   };
   kde-l10n-zh_TW = {
-    version = "zh_TW-17.08.0";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-l10n/kde-l10n-zh_TW-17.08.0.tar.xz";
-      sha256 = "04qq28sf2pjb4rc32j5j9cnhw0h4hpw69gikb5s06324mmmvap0f";
-      name = "kde-l10n-zh_TW-17.08.0.tar.xz";
-    };
-  };
-  kde-runtime = {
-    version = "17.08.0";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kde-runtime-17.08.0.tar.xz";
-      sha256 = "14j61bsrrpajw5djk7aa49xid2lg51a886y3q1xdv3dnflmldm70";
-      name = "kde-runtime-17.08.0.tar.xz";
-    };
-  };
-  kdebugsettings = {
-    version = "17.08.0";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdebugsettings-17.08.0.tar.xz";
-      sha256 = "057z4bi9mlpdyb8giq5zsgm1fzfq7sz05a0p4is8cawlyjji8qd3";
-      name = "kdebugsettings-17.08.0.tar.xz";
-    };
-  };
-  kdeedu-data = {
-    version = "17.08.0";
+    version = "zh_TW-17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdeedu-data-17.08.0.tar.xz";
-      sha256 = "1w5zvzgqa8jzvqkgc16sffj6fygrizqmy5lzmxhisnph8im5rxyp";
-      name = "kdeedu-data-17.08.0.tar.xz";
-    };
-  };
-  kdegraphics-mobipocket = {
-    version = "17.08.0";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdegraphics-mobipocket-17.08.0.tar.xz";
-      sha256 = "1r66s3yay2pvy77pfa8g1s07iq4v2fiz9nl4lxhd8lvdg7jxa88i";
-      name = "kdegraphics-mobipocket-17.08.0.tar.xz";
-    };
-  };
-  kdegraphics-thumbnailers = {
-    version = "17.08.0";
-    src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdegraphics-thumbnailers-17.08.0.tar.xz";
-      sha256 = "0cp2p5nmxxg09wfrhg7qzz781rbxyml42y6l42njqfphgxsyqs5h";
-      name = "kdegraphics-thumbnailers-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-l10n/kde-l10n-zh_TW-17.08.1.tar.xz";
+      sha256 = "02lkg354vq3sqvy4iib51yynjb5yx0hsqh1alik97wajawv4fkrc";
+      name = "kde-l10n-zh_TW-17.08.1.tar.xz";
     };
   };
   kdelibs = {
-    version = "4.14.35";
+    version = "4.14.36";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdelibs-4.14.35.tar.xz";
-      sha256 = "00zkbamzqw1jmxc344dlwvprhdd59bblkj2yalxhc7fy11sbsclp";
-      name = "kdelibs-4.14.35.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kdelibs-4.14.36.tar.xz";
+      sha256 = "08x5frbbgib9agn9ixslpx41wki8ky4l1r60xrl2pmywmwld4ag1";
+      name = "kdelibs-4.14.36.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdenetwork-filesharing-17.08.0.tar.xz";
-      sha256 = "0m4z3mf40sp874ml128489isqjihn5a92gpcn1wbx6j9d37g0aah";
-      name = "kdenetwork-filesharing-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kdenetwork-filesharing-17.08.1.tar.xz";
+      sha256 = "1m79c4ww25gcx4aiwjwp81r18i8s2x6afpp76xi2am6v4sd8rjb3";
+      name = "kdenetwork-filesharing-17.08.1.tar.xz";
     };
   };
   kdenlive = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdenlive-17.08.0.tar.xz";
-      sha256 = "0dnapnr7fdqf0ng99q7wvzyipvkpzb75xm379jynwv15x5isc7di";
-      name = "kdenlive-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kdenlive-17.08.1.tar.xz";
+      sha256 = "0cj618pjkack3wj66nbq4src460la5qryylblswg2nzm0svqawqh";
+      name = "kdenlive-17.08.1.tar.xz";
     };
   };
   kdepim-addons = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdepim-addons-17.08.0.tar.xz";
-      sha256 = "0ksa8k1hssclq4q6q14gc9jjg7k8iy6fq2wsxv6i3yjvbslkiyzd";
-      name = "kdepim-addons-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kdepim-addons-17.08.1.tar.xz";
+      sha256 = "105b8pf9g44b5fz8vy404jiysz7sccvllz0bvhi9ihv7a3g4gihg";
+      name = "kdepim-addons-17.08.1.tar.xz";
     };
   };
   kdepim-apps-libs = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdepim-apps-libs-17.08.0.tar.xz";
-      sha256 = "0zlg5d4arf0qqdys5p30965868hwb24cj39h2xfbb4jqi7gh3nvv";
-      name = "kdepim-apps-libs-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kdepim-apps-libs-17.08.1.tar.xz";
+      sha256 = "000gmblsgyzgml6h4v3ccr2n0n7s359rb91higiyrzkxi1cq0bh8";
+      name = "kdepim-apps-libs-17.08.1.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "17.08.0";
+    version = "17.08.1";
+    src = fetchurl {
+      url = "${mirror}/stable/applications/17.08.1/src/kdepim-runtime-17.08.1.tar.xz";
+      sha256 = "0q19j5dr0lml9v88ma32vqypi3jzg2dkjzv9adl48k9d2yrywq5n";
+      name = "kdepim-runtime-17.08.1.tar.xz";
+    };
+  };
+  kde-runtime = {
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdepim-runtime-17.08.0.tar.xz";
-      sha256 = "0mdw7m16pl3z32ri0hng08apg045f0dhr3q68alq6cs743b74dy3";
-      name = "kdepim-runtime-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kde-runtime-17.08.1.tar.xz";
+      sha256 = "0gl24dpkxbkjq7kqj2i022w82daihxnyi2ccld0ql9680w73s3zg";
+      name = "kde-runtime-17.08.1.tar.xz";
     };
   };
   kdesdk-kioslaves = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdesdk-kioslaves-17.08.0.tar.xz";
-      sha256 = "0jpbv0rjc5pw1ym74khdkg0jm5qhszamb5ahj0l7da9bphshdj3v";
-      name = "kdesdk-kioslaves-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kdesdk-kioslaves-17.08.1.tar.xz";
+      sha256 = "10nz2ai5iahva93psw1dd86npwcp5xlx80n12biwqfgwj5d380k8";
+      name = "kdesdk-kioslaves-17.08.1.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdesdk-thumbnailers-17.08.0.tar.xz";
-      sha256 = "09hh2m6mbblsj7a9wy9xpsl9irdw4agadwgrgpzi75ixdfwl998y";
-      name = "kdesdk-thumbnailers-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kdesdk-thumbnailers-17.08.1.tar.xz";
+      sha256 = "11d7vch9fc5w42wlq8bz3wpb68sjslvvqpqs67d155w682z1q4q1";
+      name = "kdesdk-thumbnailers-17.08.1.tar.xz";
     };
   };
   kdf = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdf-17.08.0.tar.xz";
-      sha256 = "1qqr4a65p9bxkmv6rnyy0qlg21nqi59zxaxg6p2qb35vy19n1izd";
-      name = "kdf-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kdf-17.08.1.tar.xz";
+      sha256 = "09sjv6z5565mvgnicwaykisgrh859m7h8wfggmqs3rgldsi3iy0p";
+      name = "kdf-17.08.1.tar.xz";
     };
   };
   kdialog = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdialog-17.08.0.tar.xz";
-      sha256 = "166q8nhxcnw4g727nq89vva7sidrg6jxi6v54rhdnlgqdvf1y5kb";
-      name = "kdialog-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kdialog-17.08.1.tar.xz";
+      sha256 = "1j5ahq4xksl0jrxcisai0mnk6vr126qbabd9hnwq491f419l3zh1";
+      name = "kdialog-17.08.1.tar.xz";
     };
   };
   kdiamond = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kdiamond-17.08.0.tar.xz";
-      sha256 = "0hz34w1anpihcb0wdx2kyp7ypi7ama48vjhax2520h5gaxfpy8lj";
-      name = "kdiamond-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kdiamond-17.08.1.tar.xz";
+      sha256 = "07is91glcffrznsg72drmyqmz3lyki62g6ijc14x5i7k8v26nlhi";
+      name = "kdiamond-17.08.1.tar.xz";
     };
   };
   keditbookmarks = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/keditbookmarks-17.08.0.tar.xz";
-      sha256 = "0l26chf97ak4vqil8v5ya62376j7hh0xgabbav5ay8i1d0sk6p6z";
-      name = "keditbookmarks-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/keditbookmarks-17.08.1.tar.xz";
+      sha256 = "1k18if8ssjwj8mgp2jgxxwa8hh6x5w402i8fb2nsc7b4khw02y9q";
+      name = "keditbookmarks-17.08.1.tar.xz";
     };
   };
   kfilereplace = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kfilereplace-17.08.0.tar.xz";
-      sha256 = "1a1hfjzv9vgfyf1n1ihr5rqzc5javpn4y7h70babl37s54i9k3xj";
-      name = "kfilereplace-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kfilereplace-17.08.1.tar.xz";
+      sha256 = "1ra01im1yp5k73m2hyz72d73qhwv3by1zyipn4l1m2m4r62kwjcr";
+      name = "kfilereplace-17.08.1.tar.xz";
     };
   };
   kfind = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kfind-17.08.0.tar.xz";
-      sha256 = "1ryl0xwpyww8sipignr8j3dfq79cf1apm47vc4r8dk1704qzm4v9";
-      name = "kfind-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kfind-17.08.1.tar.xz";
+      sha256 = "114l6b081ddxx51ndkqjl9jnvy00nyydn245y1kskfbzk2yry1jb";
+      name = "kfind-17.08.1.tar.xz";
     };
   };
   kfloppy = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kfloppy-17.08.0.tar.xz";
-      sha256 = "1gyrgii897r4habi9kmls258pv40zs6hrgyfhcyqibl3vk4ndgfb";
-      name = "kfloppy-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kfloppy-17.08.1.tar.xz";
+      sha256 = "1afnlbk42g6sm7y7xkqnxr24mz2s95qkaap2s3zqc469gj1vlnxa";
+      name = "kfloppy-17.08.1.tar.xz";
     };
   };
   kfourinline = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kfourinline-17.08.0.tar.xz";
-      sha256 = "02zbriz434n9xk5rrb3y0y76hrizbf0mq3pl679fa89jcqaml1fj";
-      name = "kfourinline-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kfourinline-17.08.1.tar.xz";
+      sha256 = "12cy3sarcy361wivlbpx2cxc2yaffr2xfy4dwz3iz6vzx49mhyky";
+      name = "kfourinline-17.08.1.tar.xz";
     };
   };
   kgeography = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kgeography-17.08.0.tar.xz";
-      sha256 = "03xwpdngikjiml4kxbp0n893xzvb21h6cyj4xp09j19db9gj0jd7";
-      name = "kgeography-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kgeography-17.08.1.tar.xz";
+      sha256 = "1mjfacc850pqsgylwfcvp7yv0c4f1qgk0y7pgwrx2nspf8i1wwhc";
+      name = "kgeography-17.08.1.tar.xz";
     };
   };
   kget = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kget-17.08.0.tar.xz";
-      sha256 = "1h1svqyj2d8qpw65zidzk90smh0d4dbxzzsi8ar0hvgr8d0lq157";
-      name = "kget-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kget-17.08.1.tar.xz";
+      sha256 = "182l5hd5hfbpl88p9yzc54n8m0mi2fffp19sjdhhadmyx142inc1";
+      name = "kget-17.08.1.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kgoldrunner-17.08.0.tar.xz";
-      sha256 = "0iw7f8760fgy08g9pncnvfv8ynj673glfb8bf6hmwylpa3nddz54";
-      name = "kgoldrunner-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kgoldrunner-17.08.1.tar.xz";
+      sha256 = "0rzhg7hk07yaghflskiz4wh5d3jdfvhzig3zyyhimwir90lj1gxx";
+      name = "kgoldrunner-17.08.1.tar.xz";
     };
   };
   kgpg = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kgpg-17.08.0.tar.xz";
-      sha256 = "1kbndyswhx5l5s566gg22n8yqk372gpk53iiksizr6mrjx3wjvf8";
-      name = "kgpg-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kgpg-17.08.1.tar.xz";
+      sha256 = "1hcg9zv4f2bj1210fahxap1fnyk7zdj3gfpfpdrww6qga5z4dzcy";
+      name = "kgpg-17.08.1.tar.xz";
     };
   };
   khangman = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/khangman-17.08.0.tar.xz";
-      sha256 = "1wvz8p05lsmip65wcwsxzii6sgk48vqw8plghafd7x2dlbzwv3bi";
-      name = "khangman-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/khangman-17.08.1.tar.xz";
+      sha256 = "17xk64lclbw2gcpnfpzi9sqryr8wl8g1v19gqrplvq4zw7qfanr5";
+      name = "khangman-17.08.1.tar.xz";
     };
   };
   khelpcenter = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/khelpcenter-17.08.0.tar.xz";
-      sha256 = "00i9nq837z6khvz06bvfndv37vhpl72dg0mx9s8wnifni5nixshm";
-      name = "khelpcenter-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/khelpcenter-17.08.1.tar.xz";
+      sha256 = "1js7sk1hdp3k7d4gjk8rzq5rw1al8bh0ap5irw5551kvbagm5dp4";
+      name = "khelpcenter-17.08.1.tar.xz";
     };
   };
   kholidays = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kholidays-17.08.0.tar.xz";
-      sha256 = "1dyy03dcm6j0wrn71pxmdfhxph7hgvdnkcsrl0q6g2br01yjy7fl";
-      name = "kholidays-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kholidays-17.08.1.tar.xz";
+      sha256 = "0gsvidakx0q0wqy2bgwq339hwghdcl882nvzj445hnmy10r2d6jk";
+      name = "kholidays-17.08.1.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kidentitymanagement-17.08.0.tar.xz";
-      sha256 = "0xwnydrsw4g8ym415qi93hkhmghspwrdyzl5kw6vhl8xwm67h7i5";
-      name = "kidentitymanagement-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kidentitymanagement-17.08.1.tar.xz";
+      sha256 = "1ippkav5nvfckp4145gcwa2hdl7zjw8bcaq6af5kcxqmvlcndvwv";
+      name = "kidentitymanagement-17.08.1.tar.xz";
     };
   };
   kig = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kig-17.08.0.tar.xz";
-      sha256 = "1f7w40glwbpqv33alpssg8vapx7sw6q3wbdw22r3ivlrqfy3lfmb";
-      name = "kig-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kig-17.08.1.tar.xz";
+      sha256 = "0gzfdpi4qlmwg6hkx1slvnxlynsfgwv18a9law05hg35hs6zxzfk";
+      name = "kig-17.08.1.tar.xz";
     };
   };
   kigo = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kigo-17.08.0.tar.xz";
-      sha256 = "04d4dg9w57cl6hfhwxc7l6hfas19q02l4wszvqbnagci333nqbsm";
-      name = "kigo-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kigo-17.08.1.tar.xz";
+      sha256 = "0c498rzvmfkl0q5hnhddlx38qwyzsz4lh05cy5v4zpq8idvnxzj5";
+      name = "kigo-17.08.1.tar.xz";
     };
   };
   killbots = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/killbots-17.08.0.tar.xz";
-      sha256 = "1h5z310nvkn8dsamzifr4njwasyv9w32dy1i0qwkc6x8672n4xhi";
-      name = "killbots-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/killbots-17.08.1.tar.xz";
+      sha256 = "0yay6pr83rh5slklmxvw3jr2bky7k5cgf55a8r6al5b4vsx2802r";
+      name = "killbots-17.08.1.tar.xz";
     };
   };
   kimagemapeditor = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kimagemapeditor-17.08.0.tar.xz";
-      sha256 = "0klal67dzrr8l9x3xw4z54llwgf2r19xc2jfi4a8qmn3kqm2inmm";
-      name = "kimagemapeditor-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kimagemapeditor-17.08.1.tar.xz";
+      sha256 = "158vrszvz2acnbzvmjprg1j2knarffvg8awwjcfg3zn2i6arwwsg";
+      name = "kimagemapeditor-17.08.1.tar.xz";
     };
   };
   kimap = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kimap-17.08.0.tar.xz";
-      sha256 = "0s2sfdlzaz6bj5rz077hnli500ddx53j6lvka1pyz7pc2qfj5lpp";
-      name = "kimap-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kimap-17.08.1.tar.xz";
+      sha256 = "1vch7y153jg010mcz7qjxjp6f3gfxrczbfh3bvx8q70cqfmx7ssm";
+      name = "kimap-17.08.1.tar.xz";
     };
   };
   kio-extras = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kio-extras-17.08.0.tar.xz";
-      sha256 = "0yfg3jjzblrpsi0mc08sfg5lyzr4q4bqg23vha1b4wk323kx758f";
-      name = "kio-extras-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kio-extras-17.08.1.tar.xz";
+      sha256 = "1hk09yavrr1dqvxjsdg9rmn6j8jzczhnfyn71hyfbglshvlhwm8m";
+      name = "kio-extras-17.08.1.tar.xz";
     };
   };
   kiriki = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kiriki-17.08.0.tar.xz";
-      sha256 = "10f7qydq97l65wrcxfvjvd0amal5achp6zdl33k04sx3dv62wb63";
-      name = "kiriki-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kiriki-17.08.1.tar.xz";
+      sha256 = "0cxmxxwn6ps00kf64z61r3k7iyr5falrbzmf6gz19m535b79drhi";
+      name = "kiriki-17.08.1.tar.xz";
     };
   };
   kiten = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kiten-17.08.0.tar.xz";
-      sha256 = "1j1qqz1vxgc8746qn9ss8p2qy8c099pfwscfsmd6fj3p04hm0xp7";
-      name = "kiten-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kiten-17.08.1.tar.xz";
+      sha256 = "1yp2r5linfkknvn5dx4vf2f6vxg3kzrpiqsrg34q957wvfsc91qm";
+      name = "kiten-17.08.1.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kjumpingcube-17.08.0.tar.xz";
-      sha256 = "1a3lyyx7gx3brwyz3dzzf193088v510vjjr6vvlp7p1af0y5rxjp";
-      name = "kjumpingcube-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kjumpingcube-17.08.1.tar.xz";
+      sha256 = "161px7wad80a3p6hr27dj0990jb7j143q77q7ca308qysmffghnz";
+      name = "kjumpingcube-17.08.1.tar.xz";
     };
   };
   kldap = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kldap-17.08.0.tar.xz";
-      sha256 = "1dn37m64sqp816c2mnjcd7vb58bl9zy3zpmf4zghyhnln4hljnjq";
-      name = "kldap-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kldap-17.08.1.tar.xz";
+      sha256 = "11j0ai0y022xxgiw7ac5cgv8vqb3qa1dbh7n9jqz9lg8rhjch2ix";
+      name = "kldap-17.08.1.tar.xz";
     };
   };
   kleopatra = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kleopatra-17.08.0.tar.xz";
-      sha256 = "0bx4bs2ssjhasbfhvjkhwf4p22wiyfrdkkazp79vs2i1z2anjsqm";
-      name = "kleopatra-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kleopatra-17.08.1.tar.xz";
+      sha256 = "1z32xwlsslhzqzsq8ngdws1ry56myvx8j56b973scbhd29z15www";
+      name = "kleopatra-17.08.1.tar.xz";
     };
   };
   klettres = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/klettres-17.08.0.tar.xz";
-      sha256 = "12vsp99x2j7xndgm31lhjxcvzp9v4plxmzjr9yn7l72ayvgf5s61";
-      name = "klettres-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/klettres-17.08.1.tar.xz";
+      sha256 = "0s7n83smr4mrrs91bpyr3hk2s1sl3ix73scnllb6spb6gx5hhr13";
+      name = "klettres-17.08.1.tar.xz";
     };
   };
   klickety = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/klickety-17.08.0.tar.xz";
-      sha256 = "1nsf7yiqp1i0hzh053qr6b3pb6p25nr6w0z5kv6jnjpcvis1w3dj";
-      name = "klickety-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/klickety-17.08.1.tar.xz";
+      sha256 = "0zp836x7ssgk7y5fcni7ya9cfdc28ywgvlzc01f7bi7pwh57q50x";
+      name = "klickety-17.08.1.tar.xz";
     };
   };
   klines = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/klines-17.08.0.tar.xz";
-      sha256 = "1w9hyxy4fdf9cj7c97lx8553phdp2gcx3z0c2y6gb3ic6nign4x7";
-      name = "klines-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/klines-17.08.1.tar.xz";
+      sha256 = "069igz40zrwbnyvw53d59rksn2n3dxycysb9fakb165qr27kb42h";
+      name = "klines-17.08.1.tar.xz";
     };
   };
   klinkstatus = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/klinkstatus-17.08.0.tar.xz";
-      sha256 = "07zzi44x2s3sfnp373san27dbbcpcph2l6l7z5b31vmqbcr2fia1";
-      name = "klinkstatus-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/klinkstatus-17.08.1.tar.xz";
+      sha256 = "11fakg10rlf4finznc2i5h1lbh1qq37wvzd93yc8vdwax98pps44";
+      name = "klinkstatus-17.08.1.tar.xz";
     };
   };
   kmag = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kmag-17.08.0.tar.xz";
-      sha256 = "0fr4p707qhwnqz7nb52rh0xzrxwj5vxq64zpxcdxplapbhqczqkv";
-      name = "kmag-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kmag-17.08.1.tar.xz";
+      sha256 = "1y69rsdl9pz11xrbfg8p0ihm1691y3blb5jay0v228prbwsy2gn3";
+      name = "kmag-17.08.1.tar.xz";
     };
   };
   kmahjongg = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kmahjongg-17.08.0.tar.xz";
-      sha256 = "0z6k2nc11h1y8qby9knwwzppnbsl6rw0x52a571ikidakm5jg2j8";
-      name = "kmahjongg-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kmahjongg-17.08.1.tar.xz";
+      sha256 = "17f57shs79pbwdaqblb4i9ibs3b4psy38ys69i8k5j04v7mam48s";
+      name = "kmahjongg-17.08.1.tar.xz";
     };
   };
   kmail = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kmail-17.08.0.tar.xz";
-      sha256 = "1vdypb5a9fswnw4z6bj1mjmcp1kdrb0sc9yxigrj572w4hg31hjp";
-      name = "kmail-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kmail-17.08.1.tar.xz";
+      sha256 = "1c3yds59nssnqi0pxb6fjajq6yaj6ki7l83gj59wlmpsyc1nm15d";
+      name = "kmail-17.08.1.tar.xz";
     };
   };
   kmail-account-wizard = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kmail-account-wizard-17.08.0.tar.xz";
-      sha256 = "06f0fa727fxzjbxch18lhnch9krcly0crk7waciajg4jnmg1v77b";
-      name = "kmail-account-wizard-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kmail-account-wizard-17.08.1.tar.xz";
+      sha256 = "1vipb6330p67g4qpx2g1ps0fxnqb8w1agfwxnv61k3fccxpr4gkw";
+      name = "kmail-account-wizard-17.08.1.tar.xz";
     };
   };
   kmailtransport = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kmailtransport-17.08.0.tar.xz";
-      sha256 = "1liqqrk5xpzaim8kj87acavry33m5pidx7ajmbmk2hb01dhiq20z";
-      name = "kmailtransport-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kmailtransport-17.08.1.tar.xz";
+      sha256 = "1r8xbccijiw5v92qq18rccvsdn87m8mwc6g53k8gxpjx37vxrba8";
+      name = "kmailtransport-17.08.1.tar.xz";
     };
   };
   kmbox = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kmbox-17.08.0.tar.xz";
-      sha256 = "1cg9cl6a4z09adyyim7yahlg95slsw4zw4r9lqhqznmjr5nyf9bq";
-      name = "kmbox-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kmbox-17.08.1.tar.xz";
+      sha256 = "0bgjj69by4c11z7j7v7inx4gzcsn6106r28n1ds6lc1k0vv8zw2d";
+      name = "kmbox-17.08.1.tar.xz";
     };
   };
   kmime = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kmime-17.08.0.tar.xz";
-      sha256 = "1k4xicq14i35f2x3xkkhqrs2darql5rw2i2j3zd73gkmd37gdrai";
-      name = "kmime-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kmime-17.08.1.tar.xz";
+      sha256 = "178bx5pasrrlqwzjz85ba06gs9r40prwk7z4v6ar6fr9q4pa088c";
+      name = "kmime-17.08.1.tar.xz";
     };
   };
   kmines = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kmines-17.08.0.tar.xz";
-      sha256 = "1wci2wrkj96ywwvvdpbjf4270qq8x7gdbppy9la860x5nvp34xvx";
-      name = "kmines-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kmines-17.08.1.tar.xz";
+      sha256 = "1al98mzy8jrp17vq4j7np1bl5j9sd79drh78zd0343mrcqa7js28";
+      name = "kmines-17.08.1.tar.xz";
     };
   };
   kmix = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kmix-17.08.0.tar.xz";
-      sha256 = "1s3hmg2wdav2mn9ddcp2lp147xz1k5y52jql0q2w65i5dzcpav3a";
-      name = "kmix-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kmix-17.08.1.tar.xz";
+      sha256 = "1w783p49zgsj52cy3mv4zgvh8f55mdij2drzgk3qr510wsyf0cg5";
+      name = "kmix-17.08.1.tar.xz";
     };
   };
   kmousetool = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kmousetool-17.08.0.tar.xz";
-      sha256 = "0287rgx7rgwa95zfhwl6754ia58scq86qd18max8yg6l5mwjny8v";
-      name = "kmousetool-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kmousetool-17.08.1.tar.xz";
+      sha256 = "09rjvnp7f16d6cg3d5p1ah184j7710mziiiz5r0zxq7vdnkvxzlh";
+      name = "kmousetool-17.08.1.tar.xz";
     };
   };
   kmouth = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kmouth-17.08.0.tar.xz";
-      sha256 = "1gfh2akqxq4w9k8y4xpmafrn9q17c5xyc3f7vgl9r0h9jfrnndx8";
-      name = "kmouth-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kmouth-17.08.1.tar.xz";
+      sha256 = "07s3fqybprw7gprksc271pspnh81yawm5prrz0lif2awvc7wp7pm";
+      name = "kmouth-17.08.1.tar.xz";
     };
   };
   kmplot = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kmplot-17.08.0.tar.xz";
-      sha256 = "1bvx0298n3aa39qsnlzxv431w2ayhkinin1sj1indpjzs3qia8li";
-      name = "kmplot-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kmplot-17.08.1.tar.xz";
+      sha256 = "1gxhfkjdsrf8klqhqji6yzv9g4sdjcjhmyvx5j71wmrdc6pdpkpf";
+      name = "kmplot-17.08.1.tar.xz";
     };
   };
   knavalbattle = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/knavalbattle-17.08.0.tar.xz";
-      sha256 = "1v52g5jr201cyvjdhd70vsjrxa75j95d8ssy5pqfvzdb0251pxdi";
-      name = "knavalbattle-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/knavalbattle-17.08.1.tar.xz";
+      sha256 = "187n5kn5ri87a98rybsf4g5jcwvyxdnb4601iaaf4jb6rg3yf2pm";
+      name = "knavalbattle-17.08.1.tar.xz";
     };
   };
   knetwalk = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/knetwalk-17.08.0.tar.xz";
-      sha256 = "0aiasbf6ww9ccqsamvn2kljyjh4bzxccp5clysglhmliv1g6qx44";
-      name = "knetwalk-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/knetwalk-17.08.1.tar.xz";
+      sha256 = "10kjsw94yzz82af3adk9shm67kbg8f8p0xmh60jr97cm1lvz5186";
+      name = "knetwalk-17.08.1.tar.xz";
     };
   };
   knotes = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/knotes-17.08.0.tar.xz";
-      sha256 = "07cbhgxsf1qdayzxvwv6ihlz1jfq3nn0csf1qscx7qj1a2jypcv6";
-      name = "knotes-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/knotes-17.08.1.tar.xz";
+      sha256 = "0654fxaiyvhfxjyfaw9hgvv352xkix2ls7wlvyw5b15d9iqa5cl0";
+      name = "knotes-17.08.1.tar.xz";
     };
   };
   kolf = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kolf-17.08.0.tar.xz";
-      sha256 = "1y2dk5rfssnnl93wilmz3bkvk6jllyq3isy4aj6dp8v1qrisna0m";
-      name = "kolf-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kolf-17.08.1.tar.xz";
+      sha256 = "0cmqpyd157b3n3x18d6wiijyvjaavxp65nagw2r0prjz9dckd1cl";
+      name = "kolf-17.08.1.tar.xz";
     };
   };
   kollision = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kollision-17.08.0.tar.xz";
-      sha256 = "1fqlxj4792g4k10pzfk53svvfp8kkaz126z7509qrwjngq8y4bji";
-      name = "kollision-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kollision-17.08.1.tar.xz";
+      sha256 = "00chxdib0ym5x94pzgfg3zx2lixf9h5b7sfcbg0chvjlc8imfv2b";
+      name = "kollision-17.08.1.tar.xz";
     };
   };
   kolourpaint = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kolourpaint-17.08.0.tar.xz";
-      sha256 = "15xm9hf9b2bq4s66pbiqpjhshjfx7xf3gvk3cfc01xibly442xc9";
-      name = "kolourpaint-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kolourpaint-17.08.1.tar.xz";
+      sha256 = "18cf856r66gwdf149zyam53p0sqvm0bf5f0k0n62mkp80z76kbvm";
+      name = "kolourpaint-17.08.1.tar.xz";
     };
   };
   kompare = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kompare-17.08.0.tar.xz";
-      sha256 = "1rh71a152vnlhx7f5046ndlk4gb15p4jy7sqfrmnx1ssmi2vhs8g";
-      name = "kompare-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kompare-17.08.1.tar.xz";
+      sha256 = "1whsbz99cdnivq6m7irvnj0vcq82s34z9mgzd4a50z3i7ms5hmvf";
+      name = "kompare-17.08.1.tar.xz";
     };
   };
   konqueror = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/konqueror-17.08.0.tar.xz";
-      sha256 = "1ir47i0g48rabjh86xy426imw682wr6kff9cwvbf7lgl6gqkpafw";
-      name = "konqueror-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/konqueror-17.08.1.tar.xz";
+      sha256 = "1plq38ap1gdjq1s02s3km3pg8l2cgx0mkicb5jldz02qxj4z8rgy";
+      name = "konqueror-17.08.1.tar.xz";
     };
   };
   konquest = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/konquest-17.08.0.tar.xz";
-      sha256 = "1b6bw8ga4wjaa7zw344y8cb3hiylpcq5m3mj96hasri6jyd1lwp8";
-      name = "konquest-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/konquest-17.08.1.tar.xz";
+      sha256 = "01ps82zkd95w06im3x7cazwbn2m4xbr80ky16gd71v3sdgg5zpw7";
+      name = "konquest-17.08.1.tar.xz";
     };
   };
   konsole = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/konsole-17.08.0.tar.xz";
-      sha256 = "0il0hffq62plq7jdbq2a1y1djdb406639h2zz6jsmn6fbbrwxwh4";
-      name = "konsole-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/konsole-17.08.1.tar.xz";
+      sha256 = "00rrwk6i0ngg07md84bkfggdmmfknkpxiqbv37pb7xis1rvz9c8p";
+      name = "konsole-17.08.1.tar.xz";
     };
   };
   kontact = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kontact-17.08.0.tar.xz";
-      sha256 = "0cs8sjq0dlhggly1kjcqsdsjxfg717mgjzg84ac64m2gdkk213sz";
-      name = "kontact-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kontact-17.08.1.tar.xz";
+      sha256 = "1z0mqnb6567xmx7shv7v60yb2cj6wh3ndqdd9nqxp12371mgm6i0";
+      name = "kontact-17.08.1.tar.xz";
     };
   };
   kontactinterface = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kontactinterface-17.08.0.tar.xz";
-      sha256 = "01zz7zah35wfpqkmz46jxjljys4ngkh5m94ldirjg95pfrcxlsnc";
-      name = "kontactinterface-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kontactinterface-17.08.1.tar.xz";
+      sha256 = "09mpmdc65lm14s6hg1yq68i1wrawss0hl002bg9apgy2rfdk34k1";
+      name = "kontactinterface-17.08.1.tar.xz";
     };
   };
   kopete = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kopete-17.08.0.tar.xz";
-      sha256 = "0f26ln78pxdj69rvsxpbzf8554hdwcij3z488pgv8j2h9j6pwgfd";
-      name = "kopete-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kopete-17.08.1.tar.xz";
+      sha256 = "1inbw80a2mwfc2id12qn0as4l52hz3wfcvzcz3n4p393g0qfz8an";
+      name = "kopete-17.08.1.tar.xz";
     };
   };
   korganizer = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/korganizer-17.08.0.tar.xz";
-      sha256 = "0mqzbjyxb8625m2m2js8pqj8m9k8q1ali46wj96prfk1y9abnp5i";
-      name = "korganizer-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/korganizer-17.08.1.tar.xz";
+      sha256 = "0q35fyqxgwp5jv2qnpcjhfs1rkyp1jjrpmi28kqh93l04njmwvc0";
+      name = "korganizer-17.08.1.tar.xz";
     };
   };
   kpat = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kpat-17.08.0.tar.xz";
-      sha256 = "04phaqbbyys0zz7rqivifz620xmw32pvv2kkax3n37spsdiyaq5j";
-      name = "kpat-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kpat-17.08.1.tar.xz";
+      sha256 = "1bqqm5gb6mc1v8h524qnz2rfcplvz6v87gvc0jg3zcqjf2c4xn4y";
+      name = "kpat-17.08.1.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kpimtextedit-17.08.0.tar.xz";
-      sha256 = "01klpd4cqxq8cd0s32k9m44nly6w7ym41h385hw888xf356xsjpb";
-      name = "kpimtextedit-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kpimtextedit-17.08.1.tar.xz";
+      sha256 = "16ymcccfn8pw098gr6b2k1xvwinhnx8c3npawy9fiqg138a4bkh9";
+      name = "kpimtextedit-17.08.1.tar.xz";
     };
   };
   kppp = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kppp-17.08.0.tar.xz";
-      sha256 = "1bzwsjw46vj36fwir0r6l26l1fr3mpj37g87wrg8zb3g9vz6ixnp";
-      name = "kppp-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kppp-17.08.1.tar.xz";
+      sha256 = "0783rn2gzgxscnfbins0drl8j8ka0lxyg3787v9778d5993fafpf";
+      name = "kppp-17.08.1.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kqtquickcharts-17.08.0.tar.xz";
-      sha256 = "1g487xniyv6yic2wyvd3rxn0rn95anrr4djf10nglvlxzcx3fnrc";
-      name = "kqtquickcharts-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kqtquickcharts-17.08.1.tar.xz";
+      sha256 = "1zym0lcim41krv1irdfvkfb4simymairqq2cp2kiagrp3ssz28km";
+      name = "kqtquickcharts-17.08.1.tar.xz";
     };
   };
   krdc = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/krdc-17.08.0.tar.xz";
-      sha256 = "0hsp05nns2ddvg4md6lwywh8c58vxzrb8r4d512mlcvprm8w6qb4";
-      name = "krdc-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/krdc-17.08.1.tar.xz";
+      sha256 = "1lfh7w05b19bzdfmxydb0s55zgbizsh8j8vjblgsn2vihgm2f8lp";
+      name = "krdc-17.08.1.tar.xz";
     };
   };
   kremotecontrol = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kremotecontrol-17.08.0.tar.xz";
-      sha256 = "1vxb73zycw1d2spnkhv93ml1b1m8hw1g3lac77l1vq17g873ibg5";
-      name = "kremotecontrol-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kremotecontrol-17.08.1.tar.xz";
+      sha256 = "1b146xb9dnq97lswb0qnppcgjbw5vwy1y9za2k0kl3bhfvxd4qj2";
+      name = "kremotecontrol-17.08.1.tar.xz";
     };
   };
   kreversi = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kreversi-17.08.0.tar.xz";
-      sha256 = "1wi6s3rjqbc6269x856ri2a6iirnx1p9pizkqpq8yma7lpzl59ss";
-      name = "kreversi-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kreversi-17.08.1.tar.xz";
+      sha256 = "17y2iihszjshln2hwxp6nqz30iln79mwmfv8yb2bydchdy05g807";
+      name = "kreversi-17.08.1.tar.xz";
     };
   };
   krfb = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/krfb-17.08.0.tar.xz";
-      sha256 = "0kyyl4zrrx4naj5nlczmc3fn0gbc7nrb42hm43hf4c0l5djsw4vj";
-      name = "krfb-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/krfb-17.08.1.tar.xz";
+      sha256 = "1dwyx0jdg0i64pxd7phm1kq7fyaj7jls8w08sfgq3730s4s59lfj";
+      name = "krfb-17.08.1.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kross-interpreters-17.08.0.tar.xz";
-      sha256 = "0k7p1c2lpknw0q45ahgld9pcxi5f3nsbl4hima10s6n3jf91d4v9";
-      name = "kross-interpreters-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kross-interpreters-17.08.1.tar.xz";
+      sha256 = "0hzsn1kjcpy2vbqx9sxhxbz4p67wcmv6agg932iavv2hi7731j14";
+      name = "kross-interpreters-17.08.1.tar.xz";
     };
   };
   kruler = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kruler-17.08.0.tar.xz";
-      sha256 = "0rfmn3wh1k8xigpk07mcj2xd0jq85jm81ymaka0pjm8ka98njbr6";
-      name = "kruler-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kruler-17.08.1.tar.xz";
+      sha256 = "1qmlhc35vhbzfllz6wrssr62d3s3xdq15s5rkpm3w05a70bilpyq";
+      name = "kruler-17.08.1.tar.xz";
     };
   };
   ksaneplugin = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ksaneplugin-17.08.0.tar.xz";
-      sha256 = "1dyifhfyzg7p8j8h45k8m4vkvrq7nbj07810j5r8hqcmbpbjw2m1";
-      name = "ksaneplugin-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ksaneplugin-17.08.1.tar.xz";
+      sha256 = "08zl04ly9wggcr8y0azz69nvjkr4c8gnajx4w8cwlb1dkn1b5is4";
+      name = "ksaneplugin-17.08.1.tar.xz";
     };
   };
   kscd = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kscd-17.08.0.tar.xz";
-      sha256 = "0bc6npz4s4fn2vzm3xpm0si06ql9k6a9gx9b1ghxn5y2dy3hjshy";
-      name = "kscd-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kscd-17.08.1.tar.xz";
+      sha256 = "08mlbhbck68abj17mkaz76fpy4rcn0x4h4smwgxnhy88ddb15wa1";
+      name = "kscd-17.08.1.tar.xz";
     };
   };
   kshisen = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kshisen-17.08.0.tar.xz";
-      sha256 = "1b3q8fcm6pialqwljm2hwmk1k9fcwa77m55zxyb2wcyvgz9gpkjq";
-      name = "kshisen-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kshisen-17.08.1.tar.xz";
+      sha256 = "0rg465092qkzbshr0pj6z6d38nykdfz2alhzy50qi9i32r8iwy9m";
+      name = "kshisen-17.08.1.tar.xz";
     };
   };
   ksirk = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ksirk-17.08.0.tar.xz";
-      sha256 = "1qcbr7lrj1zdbyb7agf2afnc39lvinam48yrzxbv0ry62l965c82";
-      name = "ksirk-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ksirk-17.08.1.tar.xz";
+      sha256 = "1v4xqjak0nf4vqsf7p7i37x5c08vbxq18nb63bhwjlb2fgnbg0yh";
+      name = "ksirk-17.08.1.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ksnakeduel-17.08.0.tar.xz";
-      sha256 = "1vd9cspaxwxbs1lqbla292zwfyjj4giajx2n19m26x857xb6va0k";
-      name = "ksnakeduel-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ksnakeduel-17.08.1.tar.xz";
+      sha256 = "105rjym6vkzi9m0dmzwwb6491lfmb5y1dfqax9y2gi993x0l5ihl";
+      name = "ksnakeduel-17.08.1.tar.xz";
     };
   };
   kspaceduel = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kspaceduel-17.08.0.tar.xz";
-      sha256 = "1y6nyyvig6y5s99bym21xyazxly0v7pdqygkwb3rq5152bf4xi78";
-      name = "kspaceduel-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kspaceduel-17.08.1.tar.xz";
+      sha256 = "11g362hax9x8b99wvcndd4hz6q918dxcn8js16cflfxn1ry80wb6";
+      name = "kspaceduel-17.08.1.tar.xz";
     };
   };
   ksquares = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ksquares-17.08.0.tar.xz";
-      sha256 = "0fmx2zj5qrqyxg1yf2pbl2a4fq96rm088m7hmiq85ha7i1dd0wbw";
-      name = "ksquares-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ksquares-17.08.1.tar.xz";
+      sha256 = "1lw9qlfqfsmyry5v6fvhyjh23l8dj71iyp1z3y0xikaybc4rbbi1";
+      name = "ksquares-17.08.1.tar.xz";
     };
   };
   kstars = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kstars-17.08.0.tar.xz";
-      sha256 = "1k2rln20qw7rm7dxxyd3yrxbmpjhkpbqd0v82xfnqal6i3cx8xdb";
-      name = "kstars-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kstars-17.08.1.tar.xz";
+      sha256 = "1qr8y4m6lqiv3zb7f2ys7c6iw7iryk9ayibdscq113nq0blm59zs";
+      name = "kstars-17.08.1.tar.xz";
     };
   };
   ksudoku = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ksudoku-17.08.0.tar.xz";
-      sha256 = "1lysfddiy12fxnwampy3djbkrabfqch4vsvxn6hclpii8a6sx5nr";
-      name = "ksudoku-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ksudoku-17.08.1.tar.xz";
+      sha256 = "0fb9k5hdyq2alp42x17r1cfi5qz5hm9xzcwd3vz3c1kym4xavnjp";
+      name = "ksudoku-17.08.1.tar.xz";
     };
   };
   ksystemlog = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ksystemlog-17.08.0.tar.xz";
-      sha256 = "0n4387si8q8183rysmbdbyqs9d5x09qdrkd47g66bxn0w4qbwmkq";
-      name = "ksystemlog-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ksystemlog-17.08.1.tar.xz";
+      sha256 = "0wiwak8dmdm9kih2zvw2xxg67qs94imp6s24dgfxgylqqpqirlnv";
+      name = "ksystemlog-17.08.1.tar.xz";
     };
   };
   kteatime = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kteatime-17.08.0.tar.xz";
-      sha256 = "17jxrivkmrwnwrw641slm756lpqk5vg8chadn797b1w3ddr7vwl7";
-      name = "kteatime-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kteatime-17.08.1.tar.xz";
+      sha256 = "08ripkkc6b3wi499kgsng4fzk2n7kbp3i6212q47h6bmgxs8a4zp";
+      name = "kteatime-17.08.1.tar.xz";
     };
   };
   ktimer = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktimer-17.08.0.tar.xz";
-      sha256 = "12aj0v1z3y797xs3bxqa3pd4z5k9bhjbpgp1v3kf87arpvrdb9q7";
-      name = "ktimer-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktimer-17.08.1.tar.xz";
+      sha256 = "116c61k99h5y0yph2x7cz0ff99rsfblgj3db7sczhn3hkbcimakx";
+      name = "ktimer-17.08.1.tar.xz";
     };
   };
   ktnef = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktnef-17.08.0.tar.xz";
-      sha256 = "1j4yaxmz8kcar2hmsd39l7l757ca16fdzlvhljhjpii4br2lp17s";
-      name = "ktnef-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktnef-17.08.1.tar.xz";
+      sha256 = "07jflp67mf748vf0ph89dbzy2lifm8148kl957qw1z9i1h5sm869";
+      name = "ktnef-17.08.1.tar.xz";
     };
   };
   ktouch = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktouch-17.08.0.tar.xz";
-      sha256 = "1g2kxdp0734yqz8044z7z1sgwyf0n7spql1r8vwzr6zisx6gy7pb";
-      name = "ktouch-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktouch-17.08.1.tar.xz";
+      sha256 = "19m8bp655ir9n2pz6vly9q2x42gdnpfjs47nkfiix28mg4y004qj";
+      name = "ktouch-17.08.1.tar.xz";
     };
   };
   ktp-accounts-kcm = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktp-accounts-kcm-17.08.0.tar.xz";
-      sha256 = "11z8g0pcv04lh70qx4gb5226h7wm7g7bm7n14mpw8xbcnlh2sax8";
-      name = "ktp-accounts-kcm-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktp-accounts-kcm-17.08.1.tar.xz";
+      sha256 = "1kghza63ywjndcscwlkabfqnsnalf1kprghb47gjj15qn844g019";
+      name = "ktp-accounts-kcm-17.08.1.tar.xz";
     };
   };
   ktp-approver = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktp-approver-17.08.0.tar.xz";
-      sha256 = "03v2mz29r3lzwwa5bis8sn8zjjr7vdpq2f39fzkyvb3vjnkb0kh8";
-      name = "ktp-approver-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktp-approver-17.08.1.tar.xz";
+      sha256 = "07vkhhldqkabfga79sl9hdbfdk4fdizj066180dirwbdkllfwnpf";
+      name = "ktp-approver-17.08.1.tar.xz";
     };
   };
   ktp-auth-handler = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktp-auth-handler-17.08.0.tar.xz";
-      sha256 = "1yj8cn4s0p1fdlcd1zn8ai2l1rfhzg2n3qny9s2q1jz1wnbhxj1z";
-      name = "ktp-auth-handler-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktp-auth-handler-17.08.1.tar.xz";
+      sha256 = "1612gi5izaanp9rzwz163q776lszrs03a9rrx13qczdl231smyf6";
+      name = "ktp-auth-handler-17.08.1.tar.xz";
     };
   };
   ktp-call-ui = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktp-call-ui-17.08.0.tar.xz";
-      sha256 = "1vddjzcq0qy25f8qqwhck2icl9v6arihlg63fdr4bz05cifhmip4";
-      name = "ktp-call-ui-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktp-call-ui-17.08.1.tar.xz";
+      sha256 = "0881lgmp04g157q3pp1im113imrw9aihxd08hhm6h5cla5z97m46";
+      name = "ktp-call-ui-17.08.1.tar.xz";
     };
   };
   ktp-common-internals = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktp-common-internals-17.08.0.tar.xz";
-      sha256 = "1qw92sh1lhm3zmyj3jr4r1rhcnfbaipfnrr78bsfixdb784is7dk";
-      name = "ktp-common-internals-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktp-common-internals-17.08.1.tar.xz";
+      sha256 = "1nlcmlkbaj7j6y1i6gnmd7s6ks4qnmcdhwidxql4vgr6bjifr5n2";
+      name = "ktp-common-internals-17.08.1.tar.xz";
     };
   };
   ktp-contact-list = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktp-contact-list-17.08.0.tar.xz";
-      sha256 = "162fzvs8x63091arc7c4njwzz1xn5bgzai0bh57va4fzqhzxs012";
-      name = "ktp-contact-list-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktp-contact-list-17.08.1.tar.xz";
+      sha256 = "1xv0qaf05lvzwmgdfr31vynk768sc9gqrl0w1b270ks9jgsb3k9i";
+      name = "ktp-contact-list-17.08.1.tar.xz";
     };
   };
   ktp-contact-runner = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktp-contact-runner-17.08.0.tar.xz";
-      sha256 = "16j9ljcab4xmsjdbllr36a02s07w3xgpz0i4p0wzpwlfg42kb0nj";
-      name = "ktp-contact-runner-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktp-contact-runner-17.08.1.tar.xz";
+      sha256 = "150m1lr7n39n88b0kaz8494ch0ym7i68f8c3hgzaxpy0m62mskkv";
+      name = "ktp-contact-runner-17.08.1.tar.xz";
     };
   };
   ktp-desktop-applets = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktp-desktop-applets-17.08.0.tar.xz";
-      sha256 = "1n0f5a5lfb3zn8h9dvqm4c6gs39pvlnglr7lvcgqmabhvncwdxbp";
-      name = "ktp-desktop-applets-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktp-desktop-applets-17.08.1.tar.xz";
+      sha256 = "167h8z1xd6q50xbgirfc6sxlnclliidpb5lg7s1baqdvlpg8rarz";
+      name = "ktp-desktop-applets-17.08.1.tar.xz";
     };
   };
   ktp-filetransfer-handler = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktp-filetransfer-handler-17.08.0.tar.xz";
-      sha256 = "1jprbcc3cnz1h9491bbmfxs6rbq6plpl7mrkfha7p3f1qn72w0h0";
-      name = "ktp-filetransfer-handler-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktp-filetransfer-handler-17.08.1.tar.xz";
+      sha256 = "0hvy0vdznv9js9fjmhgbcmh3gq6jlnynz4mfdbj8bjff635q76az";
+      name = "ktp-filetransfer-handler-17.08.1.tar.xz";
     };
   };
   ktp-kded-module = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktp-kded-module-17.08.0.tar.xz";
-      sha256 = "1676s6w8wcwvbzgmg5vfw6i88smrzicgjbbg6q5k5hzp5xaxr8yk";
-      name = "ktp-kded-module-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktp-kded-module-17.08.1.tar.xz";
+      sha256 = "0rsb6qgf6kdizpp6iw48gxr1aka1yljcwc0wx03p6s31a9aql47w";
+      name = "ktp-kded-module-17.08.1.tar.xz";
     };
   };
   ktp-send-file = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktp-send-file-17.08.0.tar.xz";
-      sha256 = "153v1yzhjxh1afkq5r7spp45f7lzj07x61ziv74ignpshm28a69l";
-      name = "ktp-send-file-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktp-send-file-17.08.1.tar.xz";
+      sha256 = "1ncxr7cwfbqr8pwgkl3mg4zv6klss99pansmwkyh49bbjzjc9j3v";
+      name = "ktp-send-file-17.08.1.tar.xz";
     };
   };
   ktp-text-ui = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktp-text-ui-17.08.0.tar.xz";
-      sha256 = "169lb6d07xra6v25wsdzmhbpj2lhbkjxdhvgyprwv3wlh7fyd6z2";
-      name = "ktp-text-ui-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktp-text-ui-17.08.1.tar.xz";
+      sha256 = "13isirx7in0vj4p3l2m9pnjz73bf48y586qbpn0rbzpwbc7xzbmz";
+      name = "ktp-text-ui-17.08.1.tar.xz";
     };
   };
   ktuberling = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/ktuberling-17.08.0.tar.xz";
-      sha256 = "06iqdi5j7yywv4xfv6lciw8s80a1z41w0cw029l26r97yrm5qc3c";
-      name = "ktuberling-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/ktuberling-17.08.1.tar.xz";
+      sha256 = "04fsplvry85m596qkx2i7601l7pc9dag4x45sw4z325fkzvlzsx9";
+      name = "ktuberling-17.08.1.tar.xz";
     };
   };
   kturtle = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kturtle-17.08.0.tar.xz";
-      sha256 = "0ds7n7bpg4m5av48k9nqjaka94jddrxqxn61dn54c8yxx8zwka1j";
-      name = "kturtle-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kturtle-17.08.1.tar.xz";
+      sha256 = "0nrsmhdmc1qdnpwsgrhs2gd91al8b0wrm85nwia2mmyxsfnbd45l";
+      name = "kturtle-17.08.1.tar.xz";
     };
   };
   kubrick = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kubrick-17.08.0.tar.xz";
-      sha256 = "1azzy536xwcpcf37hvkrvqg63l9jn67vsw1nxa68a7vh7pw104hi";
-      name = "kubrick-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kubrick-17.08.1.tar.xz";
+      sha256 = "07lxc4i92i08hca2y6gqq3wsyp4mn857vwmy6ja40c2wh8sl6bix";
+      name = "kubrick-17.08.1.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kwalletmanager-17.08.0.tar.xz";
-      sha256 = "03dam64smpw9fqpq4kqisn5kcwvwf2rl0x5jq1ws6pxdk72cn5wj";
-      name = "kwalletmanager-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kwalletmanager-17.08.1.tar.xz";
+      sha256 = "0dq8m160kwbrjmda4hvdgq5izdnr7nnlksb9l3cvbslpc685d8h0";
+      name = "kwalletmanager-17.08.1.tar.xz";
     };
   };
   kwave = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kwave-17.08.0.tar.xz";
-      sha256 = "0zqv5iqn3nzijvhlwx303dhjj0f9ha9fvg0infn9170vhcx2v2mn";
-      name = "kwave-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kwave-17.08.1.tar.xz";
+      sha256 = "097viq7k2l4hkj0w07hnyfzfmz3apnri2n1g69ir1h37wq59fw89";
+      name = "kwave-17.08.1.tar.xz";
     };
   };
   kwordquiz = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/kwordquiz-17.08.0.tar.xz";
-      sha256 = "0mxvx4br53grsp48mx1z5vf9awlrbj6s7yipz75mj1cskzq103pb";
-      name = "kwordquiz-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/kwordquiz-17.08.1.tar.xz";
+      sha256 = "14l419ghf6xvdp2fnsdskflppzzvvhlbciwn6cicrkzmdr9zkawz";
+      name = "kwordquiz-17.08.1.tar.xz";
     };
   };
   libgravatar = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libgravatar-17.08.0.tar.xz";
-      sha256 = "1wijd89xpg82p36f4c5y3lphdpgisj66408idar7x4wfsz6x9ypj";
-      name = "libgravatar-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libgravatar-17.08.1.tar.xz";
+      sha256 = "0fn860y88pvq6mdpw1jw8msvkdmknradfp037gj9kvd5ykiicbvh";
+      name = "libgravatar-17.08.1.tar.xz";
     };
   };
   libkcddb = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libkcddb-17.08.0.tar.xz";
-      sha256 = "0cxhjf80kncmwl8gflf8mawghqz0bdwqb3sjipwy241p1irisyb4";
-      name = "libkcddb-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libkcddb-17.08.1.tar.xz";
+      sha256 = "06i8gm7rysbdlm89nw5pd3jgbvz9vy5schwyfyhk6jbvlm43sx7z";
+      name = "libkcddb-17.08.1.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libkcompactdisc-17.08.0.tar.xz";
-      sha256 = "16qa7mn9pxrghka56y4n3kg7i1wm9fp3njnpaczc5f8brl7fm8wk";
-      name = "libkcompactdisc-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libkcompactdisc-17.08.1.tar.xz";
+      sha256 = "1xrpbpg4w275afd4fbnsmjvp737v6z5nsdz5lrfxbqg8x97xb2fm";
+      name = "libkcompactdisc-17.08.1.tar.xz";
     };
   };
   libkdcraw = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libkdcraw-17.08.0.tar.xz";
-      sha256 = "0c76c055i2h4hwxp7xpnkpyn86mg8rs5z8wxzamc9yjynsym29k6";
-      name = "libkdcraw-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libkdcraw-17.08.1.tar.xz";
+      sha256 = "0r9prk1pnbm2hj5q93j7axb869lzr8v7msqhylpf3awghfmy32a0";
+      name = "libkdcraw-17.08.1.tar.xz";
     };
   };
   libkdegames = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libkdegames-17.08.0.tar.xz";
-      sha256 = "0zhfr0pq4vb7ax2wlspkczrfnqfs9w78r2l77777yhgha0mvs5hl";
-      name = "libkdegames-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libkdegames-17.08.1.tar.xz";
+      sha256 = "12w8i91pqshgb2bx4h68yni3sj7ssbcxrcdybnicg18hpcf5fzpa";
+      name = "libkdegames-17.08.1.tar.xz";
     };
   };
   libkdepim = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libkdepim-17.08.0.tar.xz";
-      sha256 = "0xf1r07hzqwnjjwkbi0a61dpmpsa33a33ac41rlaknclpvmgakxl";
-      name = "libkdepim-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libkdepim-17.08.1.tar.xz";
+      sha256 = "17pg8fwpcdkj04fwzyqgykh9a23xkmkz46mknk43b37n0bcjhxq0";
+      name = "libkdepim-17.08.1.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libkeduvocdocument-17.08.0.tar.xz";
-      sha256 = "1x779zxawd3zg341a5lph669afg8qnnbvrbblv9rd775bpygwkhj";
-      name = "libkeduvocdocument-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libkeduvocdocument-17.08.1.tar.xz";
+      sha256 = "0kv7yirw7q953qv23f0z3m1nmdpax6f6vsrbncpdz2057p51fwf4";
+      name = "libkeduvocdocument-17.08.1.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libkexiv2-17.08.0.tar.xz";
-      sha256 = "02i1nm4ggj72kgk8j0qkgqrc5kh4dg4qa62bp8q5lgi27fxijhxy";
-      name = "libkexiv2-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libkexiv2-17.08.1.tar.xz";
+      sha256 = "06qwd9lnl95vyzmj7nwgxflx82rvs5wkkwx4vnp408gya8w7cpjc";
+      name = "libkexiv2-17.08.1.tar.xz";
     };
   };
   libkface = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libkface-17.08.0.tar.xz";
-      sha256 = "08k7ci77lry0z5178w5fm0rf0rvsvfcdlhs70xg3iwzbhha3crz7";
-      name = "libkface-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libkface-17.08.1.tar.xz";
+      sha256 = "1w81dsmz9r2vx4aw5rkkg5s08jn4gqckgr1jscdxah6af354y052";
+      name = "libkface-17.08.1.tar.xz";
     };
   };
   libkgapi = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libkgapi-17.08.0.tar.xz";
-      sha256 = "1i0z16x77wmxk11w75kp1j6w6v00kr9knpryg7n3gpp4kbpnkj8c";
-      name = "libkgapi-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libkgapi-17.08.1.tar.xz";
+      sha256 = "04nww7rip0qpz9cky28ygd9chfmpp1kycpri4s84cqdicwg691bv";
+      name = "libkgapi-17.08.1.tar.xz";
     };
   };
   libkgeomap = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libkgeomap-17.08.0.tar.xz";
-      sha256 = "02njkvk9qvd6zycfa1s85mlc66jal5icg23dbh5vliiwq3xqlyix";
-      name = "libkgeomap-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libkgeomap-17.08.1.tar.xz";
+      sha256 = "0llh9ixa1wyafcvah48rfrbk4n897i97a6jrk3vnf0yrqhl8nps2";
+      name = "libkgeomap-17.08.1.tar.xz";
     };
   };
   libkipi = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libkipi-17.08.0.tar.xz";
-      sha256 = "0z1vllhfimwp7dgf2hfxwhpvfg0j6kg6n7m166ji7nalb8p5avd4";
-      name = "libkipi-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libkipi-17.08.1.tar.xz";
+      sha256 = "089avdka9rvv5j137k42d6sz6kvqci771wb8433xksnnci8r52xb";
+      name = "libkipi-17.08.1.tar.xz";
     };
   };
   libkleo = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libkleo-17.08.0.tar.xz";
-      sha256 = "0i747aq06yzl8rzznyrgwyypff4g5fdmdc1k5v63z99yf8rb0zqg";
-      name = "libkleo-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libkleo-17.08.1.tar.xz";
+      sha256 = "0d2rby5yfwpb1gy2j87kzffzn6hls3358886qhiq6pwpx2nq7chj";
+      name = "libkleo-17.08.1.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libkmahjongg-17.08.0.tar.xz";
-      sha256 = "0cya2gnqr8cjgw2abpnwvyqa243zjdr89h1dwvjyag8s0aw595af";
-      name = "libkmahjongg-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libkmahjongg-17.08.1.tar.xz";
+      sha256 = "11ciqd54isvjfccw3xc1xrdvjjmvacgvsdsxy3arcbivikmbmdqi";
+      name = "libkmahjongg-17.08.1.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libkomparediff2-17.08.0.tar.xz";
-      sha256 = "0nrd6a5agvgmqcx5bvx11s4zal9ln6q6awavbyr5m1hvccch2k1r";
-      name = "libkomparediff2-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libkomparediff2-17.08.1.tar.xz";
+      sha256 = "0vp33mkm52yn2gqy469m4wfmsrbzppl6hw1d842nm1q1csnva0v5";
+      name = "libkomparediff2-17.08.1.tar.xz";
     };
   };
   libksane = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libksane-17.08.0.tar.xz";
-      sha256 = "18s3d3m0ylbrrbf4vivc29lms9yz6ppkdb247kbmxxnwvzk867bl";
-      name = "libksane-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libksane-17.08.1.tar.xz";
+      sha256 = "0k2sjz86yw7lfij0kgn1byps2vd8c9hlrd4lizppflzxi2ajmkd0";
+      name = "libksane-17.08.1.tar.xz";
     };
   };
   libksieve = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/libksieve-17.08.0.tar.xz";
-      sha256 = "10864y6d473y93ikkw0kiz7rl85x2whb5c4ifl24w5njri3szl89";
-      name = "libksieve-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/libksieve-17.08.1.tar.xz";
+      sha256 = "01d573a415i2advgad0xzxkg8f6z5fbfmyb0iim79qqhzkbmf6bm";
+      name = "libksieve-17.08.1.tar.xz";
     };
   };
   lokalize = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/lokalize-17.08.0.tar.xz";
-      sha256 = "0aps3s5gbja1fngndfwbi21wg7kr8pr3l48hx5n4hgcpa4rxbf0n";
-      name = "lokalize-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/lokalize-17.08.1.tar.xz";
+      sha256 = "0gr1qj0ish0kp842654fli2irbrli77q1449xryik76frlyy16wj";
+      name = "lokalize-17.08.1.tar.xz";
     };
   };
   lskat = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/lskat-17.08.0.tar.xz";
-      sha256 = "0xwbyfjlkfxccnmi4kmvrar1jds7976j1m2s8sd69knfccj43n6a";
-      name = "lskat-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/lskat-17.08.1.tar.xz";
+      sha256 = "1fhkg2vjy7xpp1rnx4cp9bpvxqc4i3nymyqgph92ankal0nnw2ai";
+      name = "lskat-17.08.1.tar.xz";
     };
   };
   mailcommon = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/mailcommon-17.08.0.tar.xz";
-      sha256 = "1laqipa3mqyxzbx3xkg5jm6ah74a68fgyb37hjw52mkbf6jzqpsx";
-      name = "mailcommon-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/mailcommon-17.08.1.tar.xz";
+      sha256 = "0qw7hsy36r39l13x492mhfxj3x9inagd7fjsxvfblhgnh1c2ad0r";
+      name = "mailcommon-17.08.1.tar.xz";
     };
   };
   mailimporter = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/mailimporter-17.08.0.tar.xz";
-      sha256 = "11677y558xy0rdn5g63cpjl3nz1w5x38dfr0ky0nsylary9diwwn";
-      name = "mailimporter-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/mailimporter-17.08.1.tar.xz";
+      sha256 = "0wwciyc8azx2sln5407gv4kqcx7zfl680szxgbw533iq9kccvl0z";
+      name = "mailimporter-17.08.1.tar.xz";
     };
   };
   marble = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/marble-17.08.0.tar.xz";
-      sha256 = "1qi4fiagxp2734myd2grg38sf9bdbfys46rhmn0jp8p39dqic4di";
-      name = "marble-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/marble-17.08.1.tar.xz";
+      sha256 = "1jlz37m3a0jhnac4y6ix6n3hhxkp808qdnvxpd3my1gvn715wa58";
+      name = "marble-17.08.1.tar.xz";
     };
   };
   mbox-importer = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/mbox-importer-17.08.0.tar.xz";
-      sha256 = "15iipvs5szfjnl1r0gfx30wr4rq1l5a74wywy8lm73ma9hgb0fpc";
-      name = "mbox-importer-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/mbox-importer-17.08.1.tar.xz";
+      sha256 = "0kjxx0nvxb6dshibaipgdf4i8magmsxnqhfnph831x13mig15bcs";
+      name = "mbox-importer-17.08.1.tar.xz";
     };
   };
   messagelib = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/messagelib-17.08.0.tar.xz";
-      sha256 = "0qik1a4rka6qj28jdmdh5rk7m3p3gh27i0jcg9nxijrg7wz1hx98";
-      name = "messagelib-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/messagelib-17.08.1.tar.xz";
+      sha256 = "0srjcqbqzyk8ca9ssisrils9jwm9p6b62q4b7g9bya602cbrh38b";
+      name = "messagelib-17.08.1.tar.xz";
     };
   };
   minuet = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/minuet-17.08.0.tar.xz";
-      sha256 = "1f9pd9wzai2sqs87m70ywgqsn9azr2xnpaj2msii7cl2mn6km6wb";
-      name = "minuet-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/minuet-17.08.1.tar.xz";
+      sha256 = "17vvsnvhvpqcyrb5qlchp4na1wk5f4qlkh7w8sj162jsd1lbxr9j";
+      name = "minuet-17.08.1.tar.xz";
     };
   };
   okteta = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/okteta-17.08.0.tar.xz";
-      sha256 = "1f3041vn9p24avkj7svz9mb9sr5s5p16jvh9m7417svy307g1hii";
-      name = "okteta-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/okteta-17.08.1.tar.xz";
+      sha256 = "00wmkzjw7h99b1lmab0llwzlmh1m4xgv3yy506hjwb78z1c6wbq2";
+      name = "okteta-17.08.1.tar.xz";
     };
   };
   okular = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/okular-17.08.0.tar.xz";
-      sha256 = "0fghjj149ji6p1hi7zlzfmgsp7zrwyhz3989ff2an9yx5qvmwayg";
-      name = "okular-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/okular-17.08.1.tar.xz";
+      sha256 = "027isffca4g98qm6yx7m69cp2xjplqhnh7gy00sr1b96hhnlc9c6";
+      name = "okular-17.08.1.tar.xz";
     };
   };
   palapeli = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/palapeli-17.08.0.tar.xz";
-      sha256 = "1gv4hfjj9b7bgfsvpmdydvb8pmbqwvm2s0f0ip8mjxnfcayig4xn";
-      name = "palapeli-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/palapeli-17.08.1.tar.xz";
+      sha256 = "0nnplg88xipmnb24qj2ki5m090g8cbinbb3azkqadwsjfc13xk06";
+      name = "palapeli-17.08.1.tar.xz";
     };
   };
   parley = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/parley-17.08.0.tar.xz";
-      sha256 = "1qx10l0h4099w6xl5jnlp259glq0whqjsxl4b4a6kj4ddz55ysyr";
-      name = "parley-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/parley-17.08.1.tar.xz";
+      sha256 = "034nc5qgiy50wpnkm3d8w3cf7svj6as23sarz0h5hks4ffw1bxhg";
+      name = "parley-17.08.1.tar.xz";
     };
   };
   picmi = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/picmi-17.08.0.tar.xz";
-      sha256 = "03cl8hbxa5kfb9ji24x2svp2ids0jwyam847zncrdkg72gjmnjlb";
-      name = "picmi-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/picmi-17.08.1.tar.xz";
+      sha256 = "14kbrbq59kmqz1rd7izrp57i1a6d6nm8i73rwcl80vyla8cnvika";
+      name = "picmi-17.08.1.tar.xz";
     };
   };
-  pim-data-exporter = {
-    version = "17.08.0";
+  pimcommon = {
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/pim-data-exporter-17.08.0.tar.xz";
-      sha256 = "01n9m8ssyla5rz9cg61fv0rhl4gz02488cghak7idb18an36lfak";
-      name = "pim-data-exporter-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/pimcommon-17.08.1.tar.xz";
+      sha256 = "14vk8pnwbc4bvha26fxdfbyn0ipxj93qgan8f24kpxc7irjkr8ic";
+      name = "pimcommon-17.08.1.tar.xz";
     };
   };
-  pim-sieve-editor = {
-    version = "17.08.0";
+  pim-data-exporter = {
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/pim-sieve-editor-17.08.0.tar.xz";
-      sha256 = "0i3ry6hrdiz3wdjqw1b6mqrya3jxphrv9lx1px8grp0gs8ci0gc4";
-      name = "pim-sieve-editor-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/pim-data-exporter-17.08.1.tar.xz";
+      sha256 = "0drzj44p66ds4p42wk45755yjcs2dpysw54mzg2qx4cdv8kf1snq";
+      name = "pim-data-exporter-17.08.1.tar.xz";
     };
   };
-  pimcommon = {
-    version = "17.08.0";
+  pim-sieve-editor = {
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/pimcommon-17.08.0.tar.xz";
-      sha256 = "0vv3fxf6d9vx75gxn2lwmv43ifman5av9xxy17yzxsmvjpvf2mmv";
-      name = "pimcommon-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/pim-sieve-editor-17.08.1.tar.xz";
+      sha256 = "1hclbjs596x5niszcccnzkr6x5avg2c982prq8qcrc68cdm1h7pg";
+      name = "pim-sieve-editor-17.08.1.tar.xz";
     };
   };
   poxml = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/poxml-17.08.0.tar.xz";
-      sha256 = "1a68lddadm3iar64q4zfi4f0mp97zagfnfs3i1czdyq83hqp1c3x";
-      name = "poxml-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/poxml-17.08.1.tar.xz";
+      sha256 = "17g62xp5g4icfmbd001rhypn34a9asj8pcgj301q5v9065z44mmn";
+      name = "poxml-17.08.1.tar.xz";
     };
   };
   print-manager = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/print-manager-17.08.0.tar.xz";
-      sha256 = "0cj8ijzl3xsxyrkcpigscqj84mza5lzwsaal586zqf1z2p8pabcx";
-      name = "print-manager-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/print-manager-17.08.1.tar.xz";
+      sha256 = "0f354qblzw3vkv4fypwp3fj3i29x6b478z79q5d2n6x9nk8li5in";
+      name = "print-manager-17.08.1.tar.xz";
     };
   };
   rocs = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/rocs-17.08.0.tar.xz";
-      sha256 = "0cjz0n4bk21c6csqhr937dfyzhn8i8viy7h94pr3813vfwffd0mn";
-      name = "rocs-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/rocs-17.08.1.tar.xz";
+      sha256 = "18nygfbyiny8zpq2jm6mxs6r4b90c4dwxwzvs0a3vrc131fjc6bc";
+      name = "rocs-17.08.1.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/signon-kwallet-extension-17.08.0.tar.xz";
-      sha256 = "0nzgjrr8hgc2pmiwx3cdp9pcgw25hvr0y7mkjllyh2cigcnbw6dg";
-      name = "signon-kwallet-extension-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/signon-kwallet-extension-17.08.1.tar.xz";
+      sha256 = "1ax4l1whdxrfnl7bbs805vpp7j2m5zl55fq12vvrkw0x38m78v2h";
+      name = "signon-kwallet-extension-17.08.1.tar.xz";
     };
   };
   spectacle = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/spectacle-17.08.0.tar.xz";
-      sha256 = "1lmh53rhgbkg81xxk1dhcsxwh7shzlxvfqfs3zflq88ghm53fnzf";
-      name = "spectacle-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/spectacle-17.08.1.tar.xz";
+      sha256 = "07x01i629zk0l409kl85yv5gws7cw7mzmp1mlwxrjix153sr4jr9";
+      name = "spectacle-17.08.1.tar.xz";
     };
   };
   step = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/step-17.08.0.tar.xz";
-      sha256 = "0rqj6idzdlkljvfx6jwjlwc6ibpqmmb9w7fi4cax2h89s9fc4fqy";
-      name = "step-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/step-17.08.1.tar.xz";
+      sha256 = "11p9rdg0m42200g15lq61489zz0zkkhic2j6hyynb1z1lr9c2iga";
+      name = "step-17.08.1.tar.xz";
     };
   };
   svgpart = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/svgpart-17.08.0.tar.xz";
-      sha256 = "0gqzhm6shsirkb2h933n5slhm5kwhvjrszqbdlpm7a28643r0jgq";
-      name = "svgpart-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/svgpart-17.08.1.tar.xz";
+      sha256 = "0xr0axiyn49szwwflq50sf9wp8i5xd7qs3krwznrdzlc8jcann9j";
+      name = "svgpart-17.08.1.tar.xz";
     };
   };
   sweeper = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/sweeper-17.08.0.tar.xz";
-      sha256 = "0hxkf65jdy5qirrycr55v3v0d63x4bh3hd49wjvbh0qx4sbkazhs";
-      name = "sweeper-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/sweeper-17.08.1.tar.xz";
+      sha256 = "04gzc06p1fh7rnb3sbma2k8lav98v3w657k0sgscnv4dvsgbcqh9";
+      name = "sweeper-17.08.1.tar.xz";
     };
   };
   syndication = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/syndication-17.08.0.tar.xz";
-      sha256 = "0z5jpygkphmq2xvmnnj8nyagcx320ngnjjqphwfymp14y8yp8cla";
-      name = "syndication-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/syndication-17.08.1.tar.xz";
+      sha256 = "0ihkway75n4r3zw18z07g5k2ggby5q1cz4cqi29cws1ay6s09qb9";
+      name = "syndication-17.08.1.tar.xz";
     };
   };
   umbrello = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/umbrello-17.08.0.tar.xz";
-      sha256 = "09dnmafzqbhjymqpb8lcspaqwkprma11r4l0dhlqfmlzwbdhp9vg";
-      name = "umbrello-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/umbrello-17.08.1.tar.xz";
+      sha256 = "0xvxcncsxikmnxv98ar3gzcvxahsnja4jz1l23hiy2ib1lmcgcy7";
+      name = "umbrello-17.08.1.tar.xz";
     };
   };
   zeroconf-ioslave = {
-    version = "17.08.0";
+    version = "17.08.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.0/src/zeroconf-ioslave-17.08.0.tar.xz";
-      sha256 = "16zw9gsd89qaadhlii5c5wjfd75c1jf9ivg55fmmfsqc5nqzjf4b";
-      name = "zeroconf-ioslave-17.08.0.tar.xz";
+      url = "${mirror}/stable/applications/17.08.1/src/zeroconf-ioslave-17.08.1.tar.xz";
+      sha256 = "1crypk1cdh6cav1f6fx9p60ky1yf6hyyh1n6mih8mqjiibi1brz5";
+      name = "zeroconf-ioslave-17.08.1.tar.xz";
     };
   };
 }
