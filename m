From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] kdeApps_15_12: 15.11.90 -> 15.12.0
Date: Wed, 16 Dec 2015 15:14:39 +0000
Message-ID: <11764.patch.af5015fa8078@nixpkgs.nixlore.dev>
In-Reply-To: <11764@nixpkgs.nixlore.dev>
References: <11764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11764/commits/af5015fa8078af7a23a78c510b1500c18ff4d009
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde-apps-15.12/fetchsrcs.sh |    2 +-
 pkgs/applications/kde-apps-15.12/srcs.nix     | 1928 +++++++++--------
 2 files changed, 969 insertions(+), 961 deletions(-)

diff --git a/pkgs/applications/kde-apps-15.12/fetchsrcs.sh b/pkgs/applications/kde-apps-15.12/fetchsrcs.sh
index 334d94a5e47d..1a8c17d4ab56 100755
--- a/pkgs/applications/kde-apps-15.12/fetchsrcs.sh
+++ b/pkgs/applications/kde-apps-15.12/fetchsrcs.sh
@@ -4,7 +4,7 @@
 set -x
 
 # The trailing slash at the end is necessary!
-WGET_ARGS='http://download.kde.org/unstable/applications/15.11.90/ -A *.tar.xz'
+WGET_ARGS='http://download.kde.org/stable/applications/15.12.0/ -A *.tar.xz'
 
 mkdir tmp; cd tmp
 
diff --git a/pkgs/applications/kde-apps-15.12/srcs.nix b/pkgs/applications/kde-apps-15.12/srcs.nix
index d6eaf208b4b1..a6f6c1107317 100644
--- a/pkgs/applications/kde-apps-15.12/srcs.nix
+++ b/pkgs/applications/kde-apps-15.12/srcs.nix
@@ -3,1923 +3,1931 @@
 
 {
   akonadi = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/akonadi-15.11.90.tar.xz";
-      sha256 = "09frr1chl0lh135lh43i8fnjjw4d06npafwnvzbd0rv0gzvl89sv";
-      name = "akonadi-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/akonadi-15.12.0.tar.xz";
+      sha256 = "0xqas8nbqvs4bvsqi234rwsbi06h5i7a07cjmd3ggrrg9p0nk2i8";
+      name = "akonadi-15.12.0.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/akonadi-calendar-15.11.90.tar.xz";
-      sha256 = "0wh6f9pxl23jqgjsx0gglk4vfqy9qi9572jggqwl80j0jbzr8686";
-      name = "akonadi-calendar-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/akonadi-calendar-15.12.0.tar.xz";
+      sha256 = "1cxz2vrd1b96azs5pkhs6agdamqxya4xsaalfqgl3ii65gm5s6gf";
+      name = "akonadi-calendar-15.12.0.tar.xz";
     };
   };
   akonadi-search = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/akonadi-search-15.11.90.tar.xz";
-      sha256 = "16l9v2g2ll5dsg2skhdgprdmk57696py6llm4i1r4hj7v2xz9k9g";
-      name = "akonadi-search-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/akonadi-search-15.12.0.tar.xz";
+      sha256 = "180d1591k1c6l0ky6x0clmif1fw7pwikz2pzrh9c7kzmmdrfr3xf";
+      name = "akonadi-search-15.12.0.tar.xz";
     };
   };
   analitza = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/analitza-15.11.90.tar.xz";
-      sha256 = "101kbgw8rg5ic8033pch5z4fcirb1vzyqxa4rwflh9w3i5bkgy2c";
-      name = "analitza-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/analitza-15.12.0.tar.xz";
+      sha256 = "1z2km469f7s3mfvrgsszvffnbnihd0cbs8hp15vrd9jpsl4p7kws";
+      name = "analitza-15.12.0.tar.xz";
     };
   };
   ark = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ark-15.11.90.tar.xz";
-      sha256 = "1mccm69rqzcl9zw632fgkyb248r9c9d915yyl2lv28f873m2awai";
-      name = "ark-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ark-15.12.0.tar.xz";
+      sha256 = "0z5xhyyhs3gl7133qpa029b4gp44nql0576wczaqjy9p3hx7r9n3";
+      name = "ark-15.12.0.tar.xz";
     };
   };
   artikulate = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/artikulate-15.11.90.tar.xz";
-      sha256 = "16c6a7cm22nqnjjs1py6h031nkca7axnq1ipv14fwdwanz5mra6r";
-      name = "artikulate-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/artikulate-15.12.0.tar.xz";
+      sha256 = "0w9bbkznxxiriml4kqmswdn02ygassx8rq87k6bhvrbqziwgb8as";
+      name = "artikulate-15.12.0.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/audiocd-kio-15.11.90.tar.xz";
-      sha256 = "0vkb03hc4p3h60w138xi44jsw35hji27lkm9isi544375kcimd6b";
-      name = "audiocd-kio-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/audiocd-kio-15.12.0.tar.xz";
+      sha256 = "016bv43b3bfyx15npps7wm1zpkrfzbiyqv48p9wd32fg5blmxnd5";
+      name = "audiocd-kio-15.12.0.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/baloo-widgets-15.11.90.tar.xz";
-      sha256 = "168ld1376fh4q2g3fg1mc22j3bnsw5pc644lffcl1rsfkk6gnigi";
-      name = "baloo-widgets-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/baloo-widgets-15.12.0.tar.xz";
+      sha256 = "0lbjnwb5k5rwz4jwig7b4cm9di0b6kdr7c35ib3cy34vk2jrfzp1";
+      name = "baloo-widgets-15.12.0.tar.xz";
     };
   };
   blinken = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/blinken-15.11.90.tar.xz";
-      sha256 = "1y26azmasnx9430iflwmafzyjn9z1q1fqrd2hyy42chkgfgzzf08";
-      name = "blinken-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/blinken-15.12.0.tar.xz";
+      sha256 = "1r7wk11gqz1zklpcqb33vkqywad356g7py5967mi21nsflz00a6c";
+      name = "blinken-15.12.0.tar.xz";
     };
   };
   bomber = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/bomber-15.11.90.tar.xz";
-      sha256 = "13h65alwrnq7g7d1fhh49rixlkpyffbgxzkxdf789lc1kfpjg456";
-      name = "bomber-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/bomber-15.12.0.tar.xz";
+      sha256 = "1rcp2qmazzdsvxzy1zky4jp0vygpab6z9pmpzbjdpki5smkmpdv4";
+      name = "bomber-15.12.0.tar.xz";
     };
   };
   bovo = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/bovo-15.11.90.tar.xz";
-      sha256 = "1yrlrdakn98vlgcrv71n5gqm9w0h7hxsdn1zz44292kklky0960f";
-      name = "bovo-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/bovo-15.12.0.tar.xz";
+      sha256 = "026sxcdbvpdq07miw5z107cjaclhsphr7i3w19kw7hx911chaipk";
+      name = "bovo-15.12.0.tar.xz";
     };
   };
   cantor = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/cantor-15.11.90.tar.xz";
-      sha256 = "17dg35303mfz91mhgzysxifddwrlc69p9k0mhzasq64i5vmhz8pk";
-      name = "cantor-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/cantor-15.12.0.tar.xz";
+      sha256 = "09cyf50la3v91vqwiciq7i9c5mcjqlmq9hjrm717bcr9029abqma";
+      name = "cantor-15.12.0.tar.xz";
     };
   };
   cervisia = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/cervisia-15.11.90.tar.xz";
-      sha256 = "0ksxahl6lv3lqqdvkir9b1lkqg3j3y0yfr08ac0ib5v61cb6lfgp";
-      name = "cervisia-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/cervisia-15.12.0.tar.xz";
+      sha256 = "1gx196x33k4nb3knrfzzksxhcy1vdcgnzx3pwqmz2w7bvsdcl1vx";
+      name = "cervisia-15.12.0.tar.xz";
     };
   };
   dolphin = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/dolphin-15.11.90.tar.xz";
-      sha256 = "1w05cb1kc29f48p5spwwxx6fksd3mn6mc43n7hp8r0abkybibpgk";
-      name = "dolphin-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/dolphin-15.12.0.tar.xz";
+      sha256 = "19bkrwn842qygv2a0kwf76d5aqfw7wa1348x8vny2hmmbwk7laha";
+      name = "dolphin-15.12.0.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/dolphin-plugins-15.11.90.tar.xz";
-      sha256 = "0940mhj9v0g8b0rbkp70x6vrxk1pdhj67hv73dab63m3i2yfn4hh";
-      name = "dolphin-plugins-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/dolphin-plugins-15.12.0.tar.xz";
+      sha256 = "0l74z0v55qki1xnwsdzq68i4qyxb16xw2g1fhlp069c975jlmakv";
+      name = "dolphin-plugins-15.12.0.tar.xz";
     };
   };
   dragon = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/dragon-15.11.90.tar.xz";
-      sha256 = "1znj06dkcgqs66z9magc2i5shrv9zvsw6lrvva3sh0pvv7mw3v76";
-      name = "dragon-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/dragon-15.12.0.tar.xz";
+      sha256 = "0afjl9758hb32hmiacx5bwg9paaxpxh1y4nh2r97wzb5krny3ghr";
+      name = "dragon-15.12.0.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ffmpegthumbs-15.11.90.tar.xz";
-      sha256 = "1q2iqk6pkv8whk82q8rvpd5dknjki0dnmg72q147pgrvi5aajrvi";
-      name = "ffmpegthumbs-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ffmpegthumbs-15.12.0.tar.xz";
+      sha256 = "1i5sci7q4d9dflkgn8h2gsnah6snhlajydlgpknjb5l4dxdqbcg4";
+      name = "ffmpegthumbs-15.12.0.tar.xz";
     };
   };
   filelight = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/filelight-15.11.90.tar.xz";
-      sha256 = "0xkrd92a26rd5s471s451dwr71rw9dyzp305h2lmg9ay6bhhjf9g";
-      name = "filelight-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/filelight-15.12.0.tar.xz";
+      sha256 = "0q4xwi2nbap5f4fn5ym0azk0knp053qq3ix4vbyg2mkh9r268wd6";
+      name = "filelight-15.12.0.tar.xz";
     };
   };
   gpgmepp = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/gpgmepp-15.11.90.tar.xz";
-      sha256 = "1ygxa6miynlvc4ig08dqnrmwrv0jwl18yxa3v6i20xy1qjnpbw9w";
-      name = "gpgmepp-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/gpgmepp-15.12.0.tar.xz";
+      sha256 = "1480kx5n14ipk7sxpqpwgf2dq6jyp2b3rf7rblkis0jwqrzy61k4";
+      name = "gpgmepp-15.12.0.tar.xz";
     };
   };
   granatier = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/granatier-15.11.90.tar.xz";
-      sha256 = "1vxf9qw8y1gxjs5lpjk4439qxglgdb8wx3hlygx6a71p2vg0qgdx";
-      name = "granatier-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/granatier-15.12.0.tar.xz";
+      sha256 = "07l4aq2qfk7blmmkpc8w6xkgj7zz6qs4vv2ifpdvkjv621475bcp";
+      name = "granatier-15.12.0.tar.xz";
     };
   };
   gwenview = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/gwenview-15.11.90.tar.xz";
-      sha256 = "0n29iz2pdi848fwsz0xllylwh7mcdjrq8xwn51ysjrwf7vxc004y";
-      name = "gwenview-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/gwenview-15.12.0.tar.xz";
+      sha256 = "00rsw57ivicx4j9kyvx92nppxv7m2kr3p2skp5qlidpgygwig4n5";
+      name = "gwenview-15.12.0.tar.xz";
     };
   };
   jovie = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/jovie-15.11.90.tar.xz";
-      sha256 = "1zvx54vch6xdsig9s2nkdxs129fvcv2lbbvy18l68q1i9wn4ksnq";
-      name = "jovie-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/jovie-15.12.0.tar.xz";
+      sha256 = "107ga496j0li1bqmppc96r25iq40yby63qi4hxzr6rvql0sk4vq3";
+      name = "jovie-15.12.0.tar.xz";
     };
   };
   juk = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/juk-15.11.90.tar.xz";
-      sha256 = "1q9pzj9j5qhi70vbkcqylfpqxiclx3j0x71axn1v5svc8wrr1hv1";
-      name = "juk-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/juk-15.12.0.tar.xz";
+      sha256 = "0l0l72r6l2xpn7ym3zdvrpjl0qbn3jb4hdy371qn14s1gk1clai5";
+      name = "juk-15.12.0.tar.xz";
     };
   };
   kaccessible = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kaccessible-15.11.90.tar.xz";
-      sha256 = "03mpqp83m8m3f4kyr55v26k64sfx8nfsn4l0wcmmi166m8kdl4c2";
-      name = "kaccessible-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kaccessible-15.12.0.tar.xz";
+      sha256 = "0gg90sy5a8kmllcryj7xncbyn4w6rd0f19vnn5vgsdrhgh8b8kf8";
+      name = "kaccessible-15.12.0.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kaccounts-integration-15.11.90.tar.xz";
-      sha256 = "192ic4f9cm3w658cbmw967jx0d0w9x8jh3j1gg18lg7yfla3hmfm";
-      name = "kaccounts-integration-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kaccounts-integration-15.12.0.tar.xz";
+      sha256 = "1g5rbnhl7vfhh9ni2clrkszlns9iiibdpfxgpsjfjlljr8ai8fn8";
+      name = "kaccounts-integration-15.12.0.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kaccounts-providers-15.11.90.tar.xz";
-      sha256 = "1sc2krffspxn3lvx7jjwdqc46j628nk5x47sjwp8wpkwmawjnpy9";
-      name = "kaccounts-providers-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kaccounts-providers-15.12.0.tar.xz";
+      sha256 = "12hq0rwlqz8pjnm4p0p44q4m4vj4z1r79z5pc5glv3r0rvmn05xk";
+      name = "kaccounts-providers-15.12.0.tar.xz";
     };
   };
   kajongg = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kajongg-15.11.90.tar.xz";
-      sha256 = "1xyy3jfixbmbkzhb5lqhjd8yk4wlcc601ay5v6j24rngr3hnjmv9";
-      name = "kajongg-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kajongg-15.12.0.tar.xz";
+      sha256 = "0qbyqixvcpn5z07cwv9jzvf0dawlcsgzq776lhh49ds6hh4xgdcw";
+      name = "kajongg-15.12.0.tar.xz";
     };
   };
   kalarmcal = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kalarmcal-15.11.90.tar.xz";
-      sha256 = "0dssjcdgrzxpadl5nh1v2fz4ncjf73yngjz92w4j1i6cpfkw5lrj";
-      name = "kalarmcal-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kalarmcal-15.12.0.tar.xz";
+      sha256 = "10lj01gsg2mr2kq39nih4cv1i48mp8b5i5s01kvaf2mwhwrj2hb5";
+      name = "kalarmcal-15.12.0.tar.xz";
     };
   };
   kalgebra = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kalgebra-15.11.90.tar.xz";
-      sha256 = "1lpi4kj6vdvlh2lkxsckfz6qx868v4li8zhvqs060qxmy2w0zw58";
-      name = "kalgebra-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kalgebra-15.12.0.tar.xz";
+      sha256 = "11d5yzwv9p5fa9rz06gv3b773kcqmxd9hmkraz6i3ph2z2xdyfmc";
+      name = "kalgebra-15.12.0.tar.xz";
     };
   };
   kalzium = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kalzium-15.11.90.tar.xz";
-      sha256 = "13grbk9y1nqh4ir9764fac3hx8gxn9bya2nxqn296x7z1wibgr4m";
-      name = "kalzium-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kalzium-15.12.0.tar.xz";
+      sha256 = "1p26pz900yl8ig9vh3aa1xkxap4962477rgiysckzvil1b3z9jn4";
+      name = "kalzium-15.12.0.tar.xz";
     };
   };
   kamera = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kamera-15.11.90.tar.xz";
-      sha256 = "1nmsqrglaxgp7bg21x45lyplpz5bc7pqh3afkqd3p5mnmzpa38qi";
-      name = "kamera-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kamera-15.12.0.tar.xz";
+      sha256 = "1wa6ihbbxrdc3axj9g7ayizka2h5hv7890c8s23mrrnigf911s21";
+      name = "kamera-15.12.0.tar.xz";
     };
   };
   kanagram = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kanagram-15.11.90.tar.xz";
-      sha256 = "0lyr873l68jajqhd2bairrv6f2pgfnjsx5j0hgssgl6v32c37727";
-      name = "kanagram-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kanagram-15.12.0.tar.xz";
+      sha256 = "03faj636jaf4r7sdp4zlkl0l4v66pdphw4yzw6lp8pg2mp6ydnjl";
+      name = "kanagram-15.12.0.tar.xz";
     };
   };
   kapman = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kapman-15.11.90.tar.xz";
-      sha256 = "1hrpsn4f9k8jk1lp2cs8ykbnp3il9d495lsncrwmxycn2grd22dx";
-      name = "kapman-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kapman-15.12.0.tar.xz";
+      sha256 = "1m7dzspf7bg4z3v9slp6dr78gcmd6yn44mqx1ycmby85cwh5y39l";
+      name = "kapman-15.12.0.tar.xz";
     };
   };
   kapptemplate = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kapptemplate-15.11.90.tar.xz";
-      sha256 = "1hiz1vas8ja0n4m0jwpbhnn6fxga4shvjrls9nhga359y2adsxid";
-      name = "kapptemplate-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kapptemplate-15.12.0.tar.xz";
+      sha256 = "1inzkhg6acj2z3jlj04jf46xl6p9zc671j8j8mp8r2qdr6yiy0xa";
+      name = "kapptemplate-15.12.0.tar.xz";
     };
   };
   kate = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kate-15.11.90.tar.xz";
-      sha256 = "153pl21nin1v2419kj1iwgasgn7abxbi8shmg1dvd7s8p7rh4z77";
-      name = "kate-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kate-15.12.0.tar.xz";
+      sha256 = "0vsj28xdx58sfyxjb0x03xn3d7hbwzq9rr81jwmdp3f1np1rm5xf";
+      name = "kate-15.12.0.tar.xz";
     };
   };
   katomic = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/katomic-15.11.90.tar.xz";
-      sha256 = "0aam62g97aab9prfp64r6wcw41lc4qdsr7wp4ip4z3n4pplwsg4q";
-      name = "katomic-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/katomic-15.12.0.tar.xz";
+      sha256 = "0sgs46bqq52sy3rym5c7d4vyf20y517iykzk3c8wndg3bkmar18s";
+      name = "katomic-15.12.0.tar.xz";
     };
   };
   kblackbox = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kblackbox-15.11.90.tar.xz";
-      sha256 = "0kjfjv6955w1k8nbldaplwfjdn7nvyz6s4l1xlx1zjp8vin1gvcv";
-      name = "kblackbox-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kblackbox-15.12.0.tar.xz";
+      sha256 = "0lphzs5fn7n8z0c0kmfpqfqv8mcgj420254csil9gsp994873hia";
+      name = "kblackbox-15.12.0.tar.xz";
     };
   };
   kblocks = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kblocks-15.11.90.tar.xz";
-      sha256 = "0z7z575z5npihq7rsigrk2043n5r857x9wcj47f86r1vf4nli0vf";
-      name = "kblocks-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kblocks-15.12.0.tar.xz";
+      sha256 = "1zbs48z358h35vplr32q5nhq9gp3rfmijwg2ird25mjmxwc87bi1";
+      name = "kblocks-15.12.0.tar.xz";
     };
   };
   kblog = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kblog-15.11.90.tar.xz";
-      sha256 = "1lk27i7a18k30ayc4xbbzqs2sacib5zx0dq3fi0hm2axn9zi618w";
-      name = "kblog-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kblog-15.12.0.tar.xz";
+      sha256 = "0j6kcbzivz6ali3wyg7qyv936pvbjsf0f68xsfgci57hb4lam386";
+      name = "kblog-15.12.0.tar.xz";
     };
   };
   kbounce = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kbounce-15.11.90.tar.xz";
-      sha256 = "0nqxwiiym4bq1wgcmnvik0jwxy9866gy3slygxn3bi9mzmplnw15";
-      name = "kbounce-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kbounce-15.12.0.tar.xz";
+      sha256 = "0jgdjj7r966j1rm6vdhbdndrbiych4z1ndx5809mpxpg9b1lr427";
+      name = "kbounce-15.12.0.tar.xz";
     };
   };
   kbreakout = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kbreakout-15.11.90.tar.xz";
-      sha256 = "1lfbf65ybah5mqq0lsh2jq8wxnrr011b5pfjd8ph2cfi2140iyjp";
-      name = "kbreakout-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kbreakout-15.12.0.tar.xz";
+      sha256 = "1h9adxf4v0qb43avbamw73gzc3cij4i2z5z8fcznczb3gbmpp1h9";
+      name = "kbreakout-15.12.0.tar.xz";
     };
   };
   kbruch = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kbruch-15.11.90.tar.xz";
-      sha256 = "10p6a8hs3p9bk209w3x47bivipmsgzklb5zsw37xwrc9icvfqysf";
-      name = "kbruch-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kbruch-15.12.0.tar.xz";
+      sha256 = "0sr4nx9y15hkf74m86m1ghmw1i4jcvlxhbmh3d404z64yks97hv1";
+      name = "kbruch-15.12.0.tar.xz";
     };
   };
   kcachegrind = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kcachegrind-15.11.90.tar.xz";
-      sha256 = "1mc8vq3xkswfrdxbihv2ai473zjc1zbqzz74agx9i0iz488x1fy8";
-      name = "kcachegrind-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kcachegrind-15.12.0.tar.xz";
+      sha256 = "0gkafyf9980dryvv5mdgnv3fxxxfy5smpd1x8fmgjiyp8izg5nb9";
+      name = "kcachegrind-15.12.0.tar.xz";
     };
   };
   kcalc = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kcalc-15.11.90.tar.xz";
-      sha256 = "1cggmkydxpzija2llp4cml971z824ick3nfl03r8ap5ya65vk90i";
-      name = "kcalc-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kcalc-15.12.0.tar.xz";
+      sha256 = "0ybs87g6axmp3yip4wip0cf9lvyf37nhywravpk3z3284dl9z6cx";
+      name = "kcalc-15.12.0.tar.xz";
     };
   };
   kcalcore = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kcalcore-15.11.90.tar.xz";
-      sha256 = "1sw776d8pvp33qnm9dccmc8ggxmc66qq7lsvxndkvz7hmwq5pjs8";
-      name = "kcalcore-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kcalcore-15.12.0.tar.xz";
+      sha256 = "1zbfcbl8b7vmvzwi8969zcwb4ini3mxdc1q6n47hkmyl2rsradiq";
+      name = "kcalcore-15.12.0.tar.xz";
     };
   };
   kcalutils = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kcalutils-15.11.90.tar.xz";
-      sha256 = "1fy52kba0qfwdjkl2p61m31igs8g2hi11g48z6hblalx7y7g7qyf";
-      name = "kcalutils-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kcalutils-15.12.0.tar.xz";
+      sha256 = "0ya2wgvv5vkxil6xcibrp0di6k18qfll173rw3h417ykgf11q0ir";
+      name = "kcalutils-15.12.0.tar.xz";
     };
   };
   kcharselect = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kcharselect-15.11.90.tar.xz";
-      sha256 = "09vwsqhh8shnylcbpm91rvsk6ijf6xnbnrb6zsbf0ymp46h43jaz";
-      name = "kcharselect-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kcharselect-15.12.0.tar.xz";
+      sha256 = "0pllisc3p8nlzx8pgfclr28zvnwzgb3yrlbx33l09g7x0spn5whd";
+      name = "kcharselect-15.12.0.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kcolorchooser-15.11.90.tar.xz";
-      sha256 = "0vnf3fkad37s5irkg864r0cmdr9kwhsalydcji3zsxjcki0hfgdi";
-      name = "kcolorchooser-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kcolorchooser-15.12.0.tar.xz";
+      sha256 = "0qbl18q41jhra0arfvymhxd27y7hs6bmqwzfls80l9nxa16di57c";
+      name = "kcolorchooser-15.12.0.tar.xz";
     };
   };
   kcontacts = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kcontacts-15.11.90.tar.xz";
-      sha256 = "16x0334hgb363266k4rf7xw8dq88pi5jcds93g8q1dyyk1qgh1bx";
-      name = "kcontacts-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kcontacts-15.12.0.tar.xz";
+      sha256 = "1ijh9brvgqdva168a1inj8p8z837h2sg05smzxk4f56779z43cry";
+      name = "kcontacts-15.12.0.tar.xz";
     };
   };
   kcron = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kcron-15.11.90.tar.xz";
-      sha256 = "0y0sv96z9y3wa151rid6r5nssbznvpv26pzcf0i2axnj8pq5z8sp";
-      name = "kcron-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kcron-15.12.0.tar.xz";
+      sha256 = "03b9zwa5fm8giynfz993y51cxpchi13k58afd6w4y19733scpc8w";
+      name = "kcron-15.12.0.tar.xz";
     };
   };
   kde-baseapps = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-baseapps-15.11.90.tar.xz";
-      sha256 = "1zc2rh8ni8anjvirbmy1qypvcryfbxxjmlsmxr9zvkk4yjnffy8n";
-      name = "kde-baseapps-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-baseapps-15.12.0.tar.xz";
+      sha256 = "10l7yr9jfmzb4jh59f8mdf36bvbr7da5wacyjpgvamjzcj87l5f3";
+      name = "kde-baseapps-15.12.0.tar.xz";
     };
   };
   kdebugsettings = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdebugsettings-15.11.90.tar.xz";
-      sha256 = "1qhavzgcd4i0dydajhi8qf129kdwwbd235nawy038n4lz13daj1z";
-      name = "kdebugsettings-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdebugsettings-15.12.0.tar.xz";
+      sha256 = "0n9l6pish25a4wg1bbibfngdzwyy5lyxyjj4aicvcx415j9yzicf";
+      name = "kdebugsettings-15.12.0.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-dev-scripts-15.11.90.tar.xz";
-      sha256 = "0h5mwc6aclb2md0hifdrjqqk1h39lw2l414z0x901b49gjv9ajly";
-      name = "kde-dev-scripts-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-dev-scripts-15.12.0.tar.xz";
+      sha256 = "18xr7763778qmpg38avq23kaqcpyccr802wig5xy6b9dqv6jh894";
+      name = "kde-dev-scripts-15.12.0.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-dev-utils-15.11.90.tar.xz";
-      sha256 = "0kn1s2djs0zz530a83hq23g54xjdk3jksq9a45vgg2l2383f48m0";
-      name = "kde-dev-utils-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-dev-utils-15.12.0.tar.xz";
+      sha256 = "0707skcsnw5bzk7234w6jd1kwwqi010dyq4vnajxg52kmf4592j8";
+      name = "kde-dev-utils-15.12.0.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdeedu-data-15.11.90.tar.xz";
-      sha256 = "0fnrc0dbjxiwhbi9zknqh4n5805ydd4a7vxpnyzaqdc0gvbzvq0a";
-      name = "kdeedu-data-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdeedu-data-15.12.0.tar.xz";
+      sha256 = "125rh8wmm5p9q6py1z25s22j1xfpn7dn1czd3l0s7diaygl28li3";
+      name = "kdeedu-data-15.12.0.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdegraphics-mobipocket-15.11.90.tar.xz";
-      sha256 = "04nwsgbsysgqnjr85v4dq5rjaqys4f87vcn64rgfa6j9m6pkcx5w";
-      name = "kdegraphics-mobipocket-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdegraphics-mobipocket-15.12.0.tar.xz";
+      sha256 = "0jqz242p20xdwhy9ncxv2njksz4ymz9xh3zvynwljq5ixw6qjayz";
+      name = "kdegraphics-mobipocket-15.12.0.tar.xz";
     };
   };
   kdegraphics-strigi-analyzer = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdegraphics-strigi-analyzer-15.11.90.tar.xz";
-      sha256 = "0d8c5kf0xd804irhdisdkhaxkh5qpjf37gnkklxm77i66k5x63p9";
-      name = "kdegraphics-strigi-analyzer-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdegraphics-strigi-analyzer-15.12.0.tar.xz";
+      sha256 = "10gqbnpmzlv2rijy6yszr92aq51bsb63ypkxxpw1r9q2yzjb974b";
+      name = "kdegraphics-strigi-analyzer-15.12.0.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdegraphics-thumbnailers-15.11.90.tar.xz";
-      sha256 = "1l7n3j8qf633limppvx4gy783fyrkwq129dj46bm48j8igrpkjcl";
-      name = "kdegraphics-thumbnailers-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdegraphics-thumbnailers-15.12.0.tar.xz";
+      sha256 = "1lns9z65596rwc9899lrkw75lq8yk4hniys4c3q114s8gvqi89i5";
+      name = "kdegraphics-thumbnailers-15.12.0.tar.xz";
     };
   };
   kde-l10n-ar = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-ar-15.11.90.tar.xz";
-      sha256 = "01qkrgzvrll84mfq10ahrr9c55yd63avns5fl1yn83hg047qrxj1";
-      name = "kde-l10n-ar-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-ar-15.12.0.tar.xz";
+      sha256 = "1mhz3dylhndh3y8qxvmz41jq6rvya8l7bvd58m3lavbj1lx7n2ks";
+      name = "kde-l10n-ar-15.12.0.tar.xz";
     };
   };
   kde-l10n-bg = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-bg-15.11.90.tar.xz";
-      sha256 = "1cs0c4wsb247s8df5a7rsdjiky010i6b2m6m57jj593j8lmjgj95";
-      name = "kde-l10n-bg-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-bg-15.12.0.tar.xz";
+      sha256 = "1lnsz222jv1n3hn6ahyyshrxn33dypfdfxrfb9kqilrlqb147pv3";
+      name = "kde-l10n-bg-15.12.0.tar.xz";
     };
   };
   kde-l10n-bs = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-bs-15.11.90.tar.xz";
-      sha256 = "12hcr2yzd86n4kyxdbdnzxxjg637xmn1n72s0i9wdybgp385544k";
-      name = "kde-l10n-bs-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-bs-15.12.0.tar.xz";
+      sha256 = "1qb4axsj4832l0n6k2lrw50jjvc0pv6zs8g0yrnybpgyfmxa8157";
+      name = "kde-l10n-bs-15.12.0.tar.xz";
     };
   };
   kde-l10n-ca = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-ca-15.11.90.tar.xz";
-      sha256 = "0xxx3hic96743z38n866w6d75w66hwkc5467l7y5dxba25z1m78m";
-      name = "kde-l10n-ca-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-ca-15.12.0.tar.xz";
+      sha256 = "016kqlllv3chwnryxg72p4g9n455q1xiyy5sqncpa3gw3w65c7s7";
+      name = "kde-l10n-ca-15.12.0.tar.xz";
     };
   };
   kde-l10n-ca_valencia = {
-    version = "ca_valencia-15.11.90";
+    version = "ca_valencia-15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-ca@valencia-15.11.90.tar.xz";
-      sha256 = "05fw6vks4dm2rpa47jpds9ss57178k9vz0rgg8jfc4jdvsgs1cj6";
-      name = "kde-l10n-ca_valencia-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-ca@valencia-15.12.0.tar.xz";
+      sha256 = "1prm8lsfa9a72g9av6yl3zyjbpvfp8a6bwcqs65l98zlysb7qfma";
+      name = "kde-l10n-ca_valencia-15.12.0.tar.xz";
     };
   };
   kde-l10n-cs = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-cs-15.11.90.tar.xz";
-      sha256 = "1vr2c9wkvpziklbynzbam8y97c047ja7gmqkpjj1mhwd9iy1rs8p";
-      name = "kde-l10n-cs-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-cs-15.12.0.tar.xz";
+      sha256 = "1xf1zsmw7c5rvk9557jlrm643x6wxflk3r4zg6ddgk7nxs6l1mg0";
+      name = "kde-l10n-cs-15.12.0.tar.xz";
     };
   };
   kde-l10n-da = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-da-15.11.90.tar.xz";
-      sha256 = "1ihxgqlrm8z1srkkz44r43zqa38rb36d6z5c18ipp7186aiwzhcs";
-      name = "kde-l10n-da-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-da-15.12.0.tar.xz";
+      sha256 = "033yy4p15994lraadsmhdfmz63cmp8pds65nsrmckbicb2a748id";
+      name = "kde-l10n-da-15.12.0.tar.xz";
     };
   };
   kde-l10n-de = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-de-15.11.90.tar.xz";
-      sha256 = "0wzzg9ym17q88pb4dzg6jllmpsj49wb04sskinszvpngxxf1pl2d";
-      name = "kde-l10n-de-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-de-15.12.0.tar.xz";
+      sha256 = "1pl0rj1i8zkra27c36bj4qh5vpgb9x71zzx3dszx8pmb0y88mp55";
+      name = "kde-l10n-de-15.12.0.tar.xz";
     };
   };
   kde-l10n-el = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-el-15.11.90.tar.xz";
-      sha256 = "0sn03wvrlsci2whhwza6vq5r5mr8x66xag0kkd9jmzx76xjxrdlg";
-      name = "kde-l10n-el-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-el-15.12.0.tar.xz";
+      sha256 = "1mza3kg2jha0c5bm0s9146yispp6rhx8z9lf0bis60ppn3zprmdi";
+      name = "kde-l10n-el-15.12.0.tar.xz";
     };
   };
   kde-l10n-en_GB = {
-    version = "en_GB-15.11.90";
+    version = "en_GB-15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-en_GB-15.11.90.tar.xz";
-      sha256 = "04cv9aj7my5ffqq1lnraa628c6nkc3110zmzvchhagqnb0nhi20s";
-      name = "kde-l10n-en_GB-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-en_GB-15.12.0.tar.xz";
+      sha256 = "07nlriiccl1zaywycg25ai92avy3k7glmxglidkkngjrkg6pfq04";
+      name = "kde-l10n-en_GB-15.12.0.tar.xz";
     };
   };
   kde-l10n-eo = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-eo-15.11.90.tar.xz";
-      sha256 = "027x3hxzwa1g40zp5vwza138yyvi99a64gm568xdzvxf0h5d4dcs";
-      name = "kde-l10n-eo-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-eo-15.12.0.tar.xz";
+      sha256 = "0rn8vp25s4lza4x6s4i72wkilf043idq6smdn2mndzvff0bcpjy1";
+      name = "kde-l10n-eo-15.12.0.tar.xz";
     };
   };
   kde-l10n-es = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-es-15.11.90.tar.xz";
-      sha256 = "04vwp1wrxlgzc716kfhbfng4mvcw47zwz54p2d8gjhviskh64k5i";
-      name = "kde-l10n-es-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-es-15.12.0.tar.xz";
+      sha256 = "02iamhlj3j4y6j1v7dd6scz4fffq0pn494gy8nvi343y3dbyvqvc";
+      name = "kde-l10n-es-15.12.0.tar.xz";
     };
   };
   kde-l10n-et = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-et-15.11.90.tar.xz";
-      sha256 = "0fg6nscjhymz7dx9szcfhlx4mkx5rbqfrk4yikm849flr86i7njr";
-      name = "kde-l10n-et-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-et-15.12.0.tar.xz";
+      sha256 = "1j26ig05xp45g3cbgw80kz6kzi3966wb1hk3lr4w0l80y5f4ygxg";
+      name = "kde-l10n-et-15.12.0.tar.xz";
     };
   };
   kde-l10n-eu = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-eu-15.11.90.tar.xz";
-      sha256 = "0czfx3xi32ldsa57hd5ab43lgw9p1nrz9q82vd0kz35yfgspvp0y";
-      name = "kde-l10n-eu-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-eu-15.12.0.tar.xz";
+      sha256 = "1y0lzl5y05yv21blkllipzfjcs6k1s1znz7wkk0kcmqrvmwpx1r5";
+      name = "kde-l10n-eu-15.12.0.tar.xz";
     };
   };
   kde-l10n-fa = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-fa-15.11.90.tar.xz";
-      sha256 = "1ci4mni45imwdaf4jbisb1c1yx9kj2j3dr7267n1fvmbpxfx55bf";
-      name = "kde-l10n-fa-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-fa-15.12.0.tar.xz";
+      sha256 = "09axzs55bnfdjwmlyanljnlcx7zb179hkc7i2179px4iywn4fcw5";
+      name = "kde-l10n-fa-15.12.0.tar.xz";
     };
   };
   kde-l10n-fi = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-fi-15.11.90.tar.xz";
-      sha256 = "1nwd32h0il6bd9lxlkvxk2caf7d51w2ng6nwh8j95p4h95b8pb4j";
-      name = "kde-l10n-fi-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-fi-15.12.0.tar.xz";
+      sha256 = "141ikl2q9zhawg6ib6ppdsk03vs6fwlwzlxlg7bphfxr1nc202lw";
+      name = "kde-l10n-fi-15.12.0.tar.xz";
     };
   };
   kde-l10n-fr = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-fr-15.11.90.tar.xz";
-      sha256 = "0airxvji5z0g2ydgj0npn906z6r2wp3hjlmf1frjl29nwbj46wxw";
-      name = "kde-l10n-fr-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-fr-15.12.0.tar.xz";
+      sha256 = "170ijawwvx6kqdph09w8kb9m7zzs6xya2f73an0qvvwz40aixvnn";
+      name = "kde-l10n-fr-15.12.0.tar.xz";
     };
   };
   kde-l10n-ga = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-ga-15.11.90.tar.xz";
-      sha256 = "184i1mskqr0f59xr8g72ph1472z66y6pq4phs31s7wxqjx90icb7";
-      name = "kde-l10n-ga-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-ga-15.12.0.tar.xz";
+      sha256 = "1d3b3wqdn5n9lqdrf63la73hiacm95mbx0x9khc8navrcx17ybmv";
+      name = "kde-l10n-ga-15.12.0.tar.xz";
     };
   };
   kde-l10n-gl = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-gl-15.11.90.tar.xz";
-      sha256 = "0lllkr65dd7s388d5khj1p6q6iymdrs3m1jmj0v0npycf613pcvf";
-      name = "kde-l10n-gl-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-gl-15.12.0.tar.xz";
+      sha256 = "04d74sdqgdg5rzvzg0pnk1yj4x7x0i0k6ki2npyzd9jymcasckp7";
+      name = "kde-l10n-gl-15.12.0.tar.xz";
     };
   };
   kde-l10n-he = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-he-15.11.90.tar.xz";
-      sha256 = "0zdmpgxmzigwpliysjcjr80fdrywvk8as6s8ym1z5aliiqb8b78q";
-      name = "kde-l10n-he-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-he-15.12.0.tar.xz";
+      sha256 = "1r0j7fjg3k97dhs3q8myywm9n7cn073wy05hwv3zwc8124invgyb";
+      name = "kde-l10n-he-15.12.0.tar.xz";
     };
   };
   kde-l10n-hi = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-hi-15.11.90.tar.xz";
-      sha256 = "0qkfhdypj41ympfqk9m6nsg868wfjf1hcc785r0fh4a32mbc6h98";
-      name = "kde-l10n-hi-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-hi-15.12.0.tar.xz";
+      sha256 = "1ki2hd2ixvyiqkldhinmidbg9gw1ivrwgynlcjx31c0aasyndbjj";
+      name = "kde-l10n-hi-15.12.0.tar.xz";
     };
   };
   kde-l10n-hr = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-hr-15.11.90.tar.xz";
-      sha256 = "0aq8lnibjvjc0vchy1jfadidfl31xwwrxdmd3b3c6cd2v6fyhp5k";
-      name = "kde-l10n-hr-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-hr-15.12.0.tar.xz";
+      sha256 = "0skqv67jnwaw2zcnb73w5yfdpqagmx1bm1p6vrbh31ra8gc0v32b";
+      name = "kde-l10n-hr-15.12.0.tar.xz";
     };
   };
   kde-l10n-hu = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-hu-15.11.90.tar.xz";
-      sha256 = "0y1awp3rfmxw5h595v5cv8fqswyyjg3x69b6dhmqnrsv9jh6ww3q";
-      name = "kde-l10n-hu-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-hu-15.12.0.tar.xz";
+      sha256 = "0hm7lwajgnvqawpabbkb7i8w39xbl8dgnb8bbfxcaz9gilhzy4in";
+      name = "kde-l10n-hu-15.12.0.tar.xz";
     };
   };
   kde-l10n-ia = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-ia-15.11.90.tar.xz";
-      sha256 = "1c7sfm5nh6fbc7h0hia1w9wsszggdii6ssrly9pxxghnifx1ry8x";
-      name = "kde-l10n-ia-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-ia-15.12.0.tar.xz";
+      sha256 = "0kpj2zw1id9l9i9mhjq5wxmvx204aj1yk47yyrw6yca8mlsj3mzl";
+      name = "kde-l10n-ia-15.12.0.tar.xz";
     };
   };
   kde-l10n-id = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-id-15.11.90.tar.xz";
-      sha256 = "1k5ixg654v9pfzc0z5cf76kzfc4432shyw6hiq2h861zy96vlvz7";
-      name = "kde-l10n-id-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-id-15.12.0.tar.xz";
+      sha256 = "0xwkfa5dd1bpi345aagrbimy0jkgswjvzq1wgz4n6p3d8kazyvj0";
+      name = "kde-l10n-id-15.12.0.tar.xz";
     };
   };
   kde-l10n-is = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-is-15.11.90.tar.xz";
-      sha256 = "1gsvgydqki3h1hqmmazcj66w4f5q1w539yjksw7izw64wd94sn18";
-      name = "kde-l10n-is-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-is-15.12.0.tar.xz";
+      sha256 = "0n9ikkni821lsk6l3wvk8nir4rjnyb3pfl9dw1ffqh1q62wn8z7c";
+      name = "kde-l10n-is-15.12.0.tar.xz";
     };
   };
   kde-l10n-it = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-it-15.11.90.tar.xz";
-      sha256 = "11wdxb18wjzvv72ljzwqpbybimqg7aj3qdr1d6r2h2bmv19q5zy4";
-      name = "kde-l10n-it-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-it-15.12.0.tar.xz";
+      sha256 = "0h5bjm754gcls7gnzdvdcggnvbbqx0l16902bygdh3z2gyp76avy";
+      name = "kde-l10n-it-15.12.0.tar.xz";
     };
   };
   kde-l10n-ja = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-ja-15.11.90.tar.xz";
-      sha256 = "12mpnbrq7knkjmi3fp22qq18r0fzvii6hrgn45kyqf80s5m9cslm";
-      name = "kde-l10n-ja-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-ja-15.12.0.tar.xz";
+      sha256 = "0ga202v7vi262khdwplkljc1hdf9y85dk0g09wb70gc0mm52zzyg";
+      name = "kde-l10n-ja-15.12.0.tar.xz";
     };
   };
   kde-l10n-kk = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-kk-15.11.90.tar.xz";
-      sha256 = "0qhf5a8xwyb7nxgndainzycy4r8v1xk2qqbj3hcyhy9kz7g9cb66";
-      name = "kde-l10n-kk-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-kk-15.12.0.tar.xz";
+      sha256 = "0334ida4dhm8l6m1kqgksz68ckrfxas5b3vgnm7f4058dqvm1w6b";
+      name = "kde-l10n-kk-15.12.0.tar.xz";
     };
   };
   kde-l10n-km = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-km-15.11.90.tar.xz";
-      sha256 = "1i67pmc9q4dh96zdinhby2ffgwv3q0yzl1r83n3gk70vigbqdm4x";
-      name = "kde-l10n-km-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-km-15.12.0.tar.xz";
+      sha256 = "18ln6h2fiwspybiripqmglrkq81z0q4llnrqz7c7gzm1jg85k8w2";
+      name = "kde-l10n-km-15.12.0.tar.xz";
     };
   };
   kde-l10n-ko = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-ko-15.11.90.tar.xz";
-      sha256 = "1l453c5na6n1pmls5w702zcv0vxcf3v6a6xvkjawwr58i6dzcwkx";
-      name = "kde-l10n-ko-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-ko-15.12.0.tar.xz";
+      sha256 = "13a8iik27klxp07m798g66r5a547py2ii914pdbrx65hzgzvxn6l";
+      name = "kde-l10n-ko-15.12.0.tar.xz";
     };
   };
   kde-l10n-lt = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-lt-15.11.90.tar.xz";
-      sha256 = "0kwv9hgk9v17wg1hnx5rrlxdzjjdhj4hsgvl4jps11vaxw6z5l3y";
-      name = "kde-l10n-lt-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-lt-15.12.0.tar.xz";
+      sha256 = "1ks9ywlhxzgick1iradagc78xcnfnwmcw49d3pqdjdpw6icz1xs8";
+      name = "kde-l10n-lt-15.12.0.tar.xz";
     };
   };
   kde-l10n-lv = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-lv-15.11.90.tar.xz";
-      sha256 = "0w5cq3jrjvwyzsnwj57f2n342si9xy2bggf0904yzi2kg9fy503m";
-      name = "kde-l10n-lv-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-lv-15.12.0.tar.xz";
+      sha256 = "0l9shh6rg44qgw4lh9kp6b4rs51hn0w04dgrga0hrdm28cr1npl7";
+      name = "kde-l10n-lv-15.12.0.tar.xz";
     };
   };
   kde-l10n-mr = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-mr-15.11.90.tar.xz";
-      sha256 = "1wkxz8v8y1fkzbwdmiwphfmgdgar4cbs37d32cvlql94ivwg7bm8";
-      name = "kde-l10n-mr-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-mr-15.12.0.tar.xz";
+      sha256 = "0liivk7bibz125hj1dcq8ilwyzhdlq7bs4adiicc26dp9r1way4c";
+      name = "kde-l10n-mr-15.12.0.tar.xz";
     };
   };
   kde-l10n-nb = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-nb-15.11.90.tar.xz";
-      sha256 = "05xbfc1pv8m8qdyh9c9cxzq59xrgd1amkc00nwk2sxbnwr3nw8ks";
-      name = "kde-l10n-nb-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-nb-15.12.0.tar.xz";
+      sha256 = "1glnp3qqrhsy7vkmljqzx8ghsl1qyvmdcpdvhnjw8rdfdss5pcx2";
+      name = "kde-l10n-nb-15.12.0.tar.xz";
     };
   };
   kde-l10n-nds = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-nds-15.11.90.tar.xz";
-      sha256 = "00l83v501p73kbjwhhc22gxvyjd2fgyhdw41z89a1ghb0gg721pd";
-      name = "kde-l10n-nds-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-nds-15.12.0.tar.xz";
+      sha256 = "1p1fm1jkic7gzw2n762yfq6w9laakx831mdgl3gdp0xgx7x8mg1q";
+      name = "kde-l10n-nds-15.12.0.tar.xz";
     };
   };
   kde-l10n-nl = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-nl-15.11.90.tar.xz";
-      sha256 = "0wdfxl5a4n0iqw9sk45pbj78rp8gb1r4y1l2abkbwr8jfmfamjn1";
-      name = "kde-l10n-nl-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-nl-15.12.0.tar.xz";
+      sha256 = "1ki6bhw85zkgl132bf1q677r409sdvf7gfd51cj9p0fy63r87wym";
+      name = "kde-l10n-nl-15.12.0.tar.xz";
     };
   };
   kde-l10n-nn = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-nn-15.11.90.tar.xz";
-      sha256 = "1wzmf0yrz5dn87xg6z8df8izvdv7fricazsy5wb81aksi24hk2n2";
-      name = "kde-l10n-nn-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-nn-15.12.0.tar.xz";
+      sha256 = "1hrsk4kdk5w2bf0iplhpmajkrzflgxbwdks3vd2q5zrqkzx3ykgd";
+      name = "kde-l10n-nn-15.12.0.tar.xz";
     };
   };
   kde-l10n-pa = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-pa-15.11.90.tar.xz";
-      sha256 = "1gwphwmwg6dgmw9hak7ps1xhjkmq76cs2rbbfl5z31zjv0lhzrdm";
-      name = "kde-l10n-pa-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-pa-15.12.0.tar.xz";
+      sha256 = "1kyqdz490ix0qm3ck2c9grqkdiqdf7aw659kvdjsh34f818ns5sq";
+      name = "kde-l10n-pa-15.12.0.tar.xz";
     };
   };
   kde-l10n-pl = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-pl-15.11.90.tar.xz";
-      sha256 = "1db898g2xn1i6w343axcv91aca32n0dhxh6cri6p6jq1a0rc9vbr";
-      name = "kde-l10n-pl-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-pl-15.12.0.tar.xz";
+      sha256 = "1p3z3anik2fh9wi36ag11kyk4mfv6gjx9sgkxxdzkyd2i67jig2y";
+      name = "kde-l10n-pl-15.12.0.tar.xz";
     };
   };
   kde-l10n-pt = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-pt-15.11.90.tar.xz";
-      sha256 = "00x2iwd6929ry5r4a3h00rsxn7ssnmq29zsra2axl796dyqdbzds";
-      name = "kde-l10n-pt-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-pt-15.12.0.tar.xz";
+      sha256 = "04slrcs6f3bbi73l51lga42srx022x00lzlmn8m2617922kag92f";
+      name = "kde-l10n-pt-15.12.0.tar.xz";
     };
   };
   kde-l10n-pt_BR = {
-    version = "pt_BR-15.11.90";
+    version = "pt_BR-15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-pt_BR-15.11.90.tar.xz";
-      sha256 = "06xnn7xdzl5lqasy2sh6a323j1ny8f8i8z8ggp4d8igwcni7rkvy";
-      name = "kde-l10n-pt_BR-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-pt_BR-15.12.0.tar.xz";
+      sha256 = "1n38d2p47bavmn248sdpb0w8k9kqxpas7rkh3dgnfwsjgd7bsb6g";
+      name = "kde-l10n-pt_BR-15.12.0.tar.xz";
     };
   };
   kde-l10n-ro = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-ro-15.11.90.tar.xz";
-      sha256 = "0mganx5zh51inlrz9iyk8cvp7w33qd3y1vyxw6v1aclcc91dl4ba";
-      name = "kde-l10n-ro-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-ro-15.12.0.tar.xz";
+      sha256 = "0m9lx63d0q53c3rxmznmrsyi3kpgflg8giqgspni1pkx3injzdyv";
+      name = "kde-l10n-ro-15.12.0.tar.xz";
     };
   };
   kde-l10n-ru = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-ru-15.11.90.tar.xz";
-      sha256 = "0d0lz1jzrkv9ymdwadlmbqns9n521nv1cc0243hv7piwg9v02v1k";
-      name = "kde-l10n-ru-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-ru-15.12.0.tar.xz";
+      sha256 = "0ki1cj9bngzjjqmlsi6rgbvrkxbsr53qdyfxqndbab5r76yzkjnz";
+      name = "kde-l10n-ru-15.12.0.tar.xz";
     };
   };
   kde-l10n-sk = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-sk-15.11.90.tar.xz";
-      sha256 = "18y301b845b3zf5grcf9h4x97qc05jg7mw23j54d590x5k8ihbp6";
-      name = "kde-l10n-sk-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-sk-15.12.0.tar.xz";
+      sha256 = "1hsi3simcyc1239rjiybzv7jmcrmmc9js543s1nw9y84jn6kk78k";
+      name = "kde-l10n-sk-15.12.0.tar.xz";
     };
   };
   kde-l10n-sl = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-sl-15.11.90.tar.xz";
-      sha256 = "1mqqzhsr8m7y7pygzx9qyqq4hzpccrp20d42n2dgbqqwy4w10nyh";
-      name = "kde-l10n-sl-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-sl-15.12.0.tar.xz";
+      sha256 = "0fld0lgr070w1v9830700182lslm7pmkyrxarwbf11g7a4wzsc1s";
+      name = "kde-l10n-sl-15.12.0.tar.xz";
     };
   };
   kde-l10n-sr = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-sr-15.11.90.tar.xz";
-      sha256 = "1rb3ivad7gskdnc9i7n6vm6a8i2davrs6b7imd06lgrcxzq56yqf";
-      name = "kde-l10n-sr-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-sr-15.12.0.tar.xz";
+      sha256 = "028frgvzy000l38kpixyfxvcx9skwf9w2x5xl31172icwzyfvj28";
+      name = "kde-l10n-sr-15.12.0.tar.xz";
     };
   };
   kde-l10n-sv = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-sv-15.11.90.tar.xz";
-      sha256 = "1xs1jjjzbihxj3ix4dbmvs329b9qhb1di2933dr41qlqm4kdnczh";
-      name = "kde-l10n-sv-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-sv-15.12.0.tar.xz";
+      sha256 = "0i2qkz02nfcxi3s41as65d0m1bcp85j1024vyd0g746dy9d4qq8b";
+      name = "kde-l10n-sv-15.12.0.tar.xz";
     };
   };
   kde-l10n-tr = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-tr-15.11.90.tar.xz";
-      sha256 = "055crwxa0fim4mpb1ghpcdjrnysqbnymc3c1yz0m3gkzy1bjlf3j";
-      name = "kde-l10n-tr-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-tr-15.12.0.tar.xz";
+      sha256 = "1biw08ad87l3bpg39iz42a5chdbmarp7jq9gk6zd1z76iv930may";
+      name = "kde-l10n-tr-15.12.0.tar.xz";
     };
   };
   kde-l10n-ug = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-ug-15.11.90.tar.xz";
-      sha256 = "038lgvz17rnm8lx22gvisxf3r3ix80fvdvq18n8bnin3lfjqdhm7";
-      name = "kde-l10n-ug-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-ug-15.12.0.tar.xz";
+      sha256 = "1lhmxa9k7n0za60c9l4x0k002mzgd5hyjf2y8jwh2788vd6760fq";
+      name = "kde-l10n-ug-15.12.0.tar.xz";
     };
   };
   kde-l10n-uk = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-uk-15.11.90.tar.xz";
-      sha256 = "0yf5nja326qrqqqn7ssli83n8llqiq244a9q5ri4khdvp0i9ni7r";
-      name = "kde-l10n-uk-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-uk-15.12.0.tar.xz";
+      sha256 = "0mwmzf5zqda3py1xd6sk3wsz4636h0mg6mvd05raajiz7986bp30";
+      name = "kde-l10n-uk-15.12.0.tar.xz";
     };
   };
   kde-l10n-wa = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-wa-15.11.90.tar.xz";
-      sha256 = "03wxmf88vjg4h9dmi7jhzzq4vzabc2pr3gvl53b78l533x0ajss4";
-      name = "kde-l10n-wa-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-wa-15.12.0.tar.xz";
+      sha256 = "184syr1kydbykyjprpvh1mhhi31snjadjphzapcb1d656rlw99ig";
+      name = "kde-l10n-wa-15.12.0.tar.xz";
     };
   };
   kde-l10n-zh_CN = {
-    version = "zh_CN-15.11.90";
+    version = "zh_CN-15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-zh_CN-15.11.90.tar.xz";
-      sha256 = "04yzvrpykp07rnml1p9xdh32cnil9s2jrn2h7826gf29imwk4b79";
-      name = "kde-l10n-zh_CN-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-zh_CN-15.12.0.tar.xz";
+      sha256 = "1jyqcaa1xbgf27bpjwjyks93zj940j4f1i7ngs5d379w2g8jp8d1";
+      name = "kde-l10n-zh_CN-15.12.0.tar.xz";
     };
   };
   kde-l10n-zh_TW = {
-    version = "zh_TW-15.11.90";
+    version = "zh_TW-15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-l10n/kde-l10n-zh_TW-15.11.90.tar.xz";
-      sha256 = "0rbin45cp4iwn3pcvgks154y6jcj4qp6ah1is7l83spn5wyjw6lj";
-      name = "kde-l10n-zh_TW-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-l10n/kde-l10n-zh_TW-15.12.0.tar.xz";
+      sha256 = "0wpw1shcp2bp55smcx0xxw7g7r1rd5sm9ca9zgx979mddv8gmil3";
+      name = "kde-l10n-zh_TW-15.12.0.tar.xz";
+    };
+  };
+  kdelibs = {
+    version = "4.14.15";
+    src = fetchurl {
+      url = "${mirror}/stable/applications/15.12.0/src/kdelibs-4.14.15.tar.xz";
+      sha256 = "0698nbih5sgkr08rrsap64kpc3vil84hzgdyara62v0wmffdr7a7";
+      name = "kdelibs-4.14.15.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdenetwork-filesharing-15.11.90.tar.xz";
-      sha256 = "19rkvxgkqkqrnsj0f1lh6wjm6fwsvl0n4hvfmy4wq2w669v7b1wx";
-      name = "kdenetwork-filesharing-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdenetwork-filesharing-15.12.0.tar.xz";
+      sha256 = "03npxv2p9hy7dl6h7d1yn4f8caycgfxvgq6r8rar3lq8c170bqgj";
+      name = "kdenetwork-filesharing-15.12.0.tar.xz";
     };
   };
   kdenetwork-strigi-analyzers = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdenetwork-strigi-analyzers-15.11.90.tar.xz";
-      sha256 = "11nhrfvjqfasy9xyh3phqkbi3519z3hcf4d797w9jgd6386vw32d";
-      name = "kdenetwork-strigi-analyzers-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdenetwork-strigi-analyzers-15.12.0.tar.xz";
+      sha256 = "01axll3636r5xqzrwjwqgq8gcnm6dcbmxfr07g81wb4q479py78g";
+      name = "kdenetwork-strigi-analyzers-15.12.0.tar.xz";
     };
   };
   kdenlive = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdenlive-15.11.90.tar.xz";
-      sha256 = "0cfhcd2wvski14w5zzn2vyvya5gymigp57wl54whll5f3p67x4h4";
-      name = "kdenlive-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdenlive-15.12.0.tar.xz";
+      sha256 = "1y7vhd0i3pw67lh20f52ngcc3japnisqgs7blf84pih7ppj4lvss";
+      name = "kdenlive-15.12.0.tar.xz";
     };
   };
   kdepim = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdepim-15.11.90.tar.xz";
-      sha256 = "0iwwqmw7m06wjmx6iw2kn9ldnfz2pkvac5jvq78pmnf493v7avva";
-      name = "kdepim-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdepim-15.12.0.tar.xz";
+      sha256 = "0qh5iw8w3b2n1zv9c5hh0bcwrfisfk7ks0xmiqc711zc5r9a5nwh";
+      name = "kdepim-15.12.0.tar.xz";
     };
   };
   kdepimlibs = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdepimlibs-15.11.90.tar.xz";
-      sha256 = "0x575rqkfxfckc4rsckxiqi85mlvshqxn7pxik84iz98nrz8p73q";
-      name = "kdepimlibs-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdepimlibs-15.12.0.tar.xz";
+      sha256 = "1zyjsq8fmrs2xy1zxcpkjz70sxx7nvnvgvxnx9q2dc4ikyqf1hqr";
+      name = "kdepimlibs-15.12.0.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdepim-runtime-15.11.90.tar.xz";
-      sha256 = "16ms6j9qcsd4xpc96l6ck88x805dzafz16d7zm0whwkpkghb7jb3";
-      name = "kdepim-runtime-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdepim-runtime-15.12.0.tar.xz";
+      sha256 = "0d9p6wvg05y54mi2aa6x6882rgk6hqr9z85iqmcd4lfsw50lp7v3";
+      name = "kdepim-runtime-15.12.0.tar.xz";
     };
   };
   kde-runtime = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kde-runtime-15.11.90.tar.xz";
-      sha256 = "020gb46g8wnqypx0kxifvyfvg9vabi6cyiq4m9qg5gqixwzbfhv7";
-      name = "kde-runtime-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kde-runtime-15.12.0.tar.xz";
+      sha256 = "1qlqqicnysqfl32rpddklv1qhy8wqnhvchl7dm62i94w50w86am6";
+      name = "kde-runtime-15.12.0.tar.xz";
     };
   };
   kdesdk-kioslaves = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdesdk-kioslaves-15.11.90.tar.xz";
-      sha256 = "03m5sxagca23vb1h9s3hakn0wyr5z3wchnzsl1pnk6llbrb4s0mz";
-      name = "kdesdk-kioslaves-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdesdk-kioslaves-15.12.0.tar.xz";
+      sha256 = "1rgynw1zzn72sslgkxihrx4swx0sbz72a52smkjjhbykj10nlp54";
+      name = "kdesdk-kioslaves-15.12.0.tar.xz";
     };
   };
   kdesdk-strigi-analyzers = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdesdk-strigi-analyzers-15.11.90.tar.xz";
-      sha256 = "1ck0mcpqm0fjyc0q46y7mwcl7p23fqi5smnllvx5f2xwzkcpp9pr";
-      name = "kdesdk-strigi-analyzers-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdesdk-strigi-analyzers-15.12.0.tar.xz";
+      sha256 = "0cxrrv6ry4bjhyqw8nlzin4wajqcf0rshaiq4scgb8iy5g2cpfr5";
+      name = "kdesdk-strigi-analyzers-15.12.0.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdesdk-thumbnailers-15.11.90.tar.xz";
-      sha256 = "1l8gq4hm8r6g2nr81bb2d7vyx64b64jbcawqgsg9p90g83j5zybd";
-      name = "kdesdk-thumbnailers-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdesdk-thumbnailers-15.12.0.tar.xz";
+      sha256 = "0w1lcvv2h4ndv91i4di9v5m6d9df5a8r93cblzm57z3izflpvf89";
+      name = "kdesdk-thumbnailers-15.12.0.tar.xz";
     };
   };
   kdewebdev = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdewebdev-15.11.90.tar.xz";
-      sha256 = "0shwkqjc7r415m4zsz3cs6gks4zh9z4h83r0vjzlcmi8crnimwh7";
-      name = "kdewebdev-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdewebdev-15.12.0.tar.xz";
+      sha256 = "1xq0ayrnbskb0g6bmvcayfxkb6sws4vvjhv3s65im1rmsrqnrgly";
+      name = "kdewebdev-15.12.0.tar.xz";
     };
   };
   kdf = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdf-15.11.90.tar.xz";
-      sha256 = "14yn33svspsrh51dmnvm5q84hhxrmfasmxpy2gg4qshba85k60mf";
-      name = "kdf-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdf-15.12.0.tar.xz";
+      sha256 = "0gahpl2la6xkhbkh607b3p07csja1v43i3m29q47f3gaxj4dxpln";
+      name = "kdf-15.12.0.tar.xz";
     };
   };
   kdiamond = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kdiamond-15.11.90.tar.xz";
-      sha256 = "0qfs6jcdvvmffdpzqkb3r8s2i6r26w3ywcd914fwww4s8qghvhvg";
-      name = "kdiamond-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kdiamond-15.12.0.tar.xz";
+      sha256 = "04w7sc22cf1rvgqav2vdj1msbdggq77a8znsqgy0my2mbsqwa175";
+      name = "kdiamond-15.12.0.tar.xz";
     };
   };
   kfloppy = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kfloppy-15.11.90.tar.xz";
-      sha256 = "01qwkp7d117rbxfwm2w6h2rg547c9ih6bqwxc1i1j82cggmrb7sw";
-      name = "kfloppy-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kfloppy-15.12.0.tar.xz";
+      sha256 = "1ihbbrrxdhgkh7nk8wmpvibxiw4a7nazw0pi88pxflbjjc4f67sn";
+      name = "kfloppy-15.12.0.tar.xz";
     };
   };
   kfourinline = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kfourinline-15.11.90.tar.xz";
-      sha256 = "01lav9pgzcb8z9ranqzzf12iq0z0d5jvrn04cr927m3qnx434hqn";
-      name = "kfourinline-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kfourinline-15.12.0.tar.xz";
+      sha256 = "1z8y1q7ij9pc5wzfhpvy16yh6c000gwhas9kq3sjhzz9qynw9bd1";
+      name = "kfourinline-15.12.0.tar.xz";
     };
   };
   kgeography = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kgeography-15.11.90.tar.xz";
-      sha256 = "0x4acd9cbhabsrz88y7iya6gnpdxh19bgkxhqyd3xj70nh1n43jh";
-      name = "kgeography-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kgeography-15.12.0.tar.xz";
+      sha256 = "1sj25ijc3n1xl8xmmkg784dxjcwxg4nviw89114qllbiy6q3lczh";
+      name = "kgeography-15.12.0.tar.xz";
     };
   };
   kget = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kget-15.11.90.tar.xz";
-      sha256 = "0gzx0bnnp885bcx2bc0b5wp97dcazm5wx6aw0rlkrvz7vljb2jmh";
-      name = "kget-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kget-15.12.0.tar.xz";
+      sha256 = "0n9ah65c000x6xm04704pj6gxcgsbjfscw3gccv73vwin54y2ij5";
+      name = "kget-15.12.0.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kgoldrunner-15.11.90.tar.xz";
-      sha256 = "1aks2ipzmkkrmmjz7bic0ggvsdgn8zd8b1sk3f8rz6z3iin8s7sh";
-      name = "kgoldrunner-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kgoldrunner-15.12.0.tar.xz";
+      sha256 = "0lril6s1m9frvkac531myg3jsx2xd1pp2ggnx0463hvfzgk73nd7";
+      name = "kgoldrunner-15.12.0.tar.xz";
     };
   };
   kgpg = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kgpg-15.11.90.tar.xz";
-      sha256 = "0i0zkzm30gq84b1r3gpbbqksicv399al46rqqzahalcl3j5hq9kg";
-      name = "kgpg-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kgpg-15.12.0.tar.xz";
+      sha256 = "04y6amdjmnqg80zsrwxwixgazr3ar90a7w9mj7fiv1982xcl6wis";
+      name = "kgpg-15.12.0.tar.xz";
     };
   };
   khangman = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/khangman-15.11.90.tar.xz";
-      sha256 = "0xbybx7v8pm7ff30ckfiylb6lrf0acbnwd80wy5rabplnjq56k4z";
-      name = "khangman-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/khangman-15.12.0.tar.xz";
+      sha256 = "1d8sf29ib1v06f4apg7g40qbf61zhgpw48pkgwxs01fdax0fahlz";
+      name = "khangman-15.12.0.tar.xz";
     };
   };
   kholidays = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kholidays-15.11.90.tar.xz";
-      sha256 = "0pyd98ir6cs4abflk9lzsp847vi4wib9j970xzdp9sbi2rwqjcjh";
-      name = "kholidays-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kholidays-15.12.0.tar.xz";
+      sha256 = "0nclblhfjanvisn8xnis2b5y06cgk5wgqwzakywr74rffsg7nsqh";
+      name = "kholidays-15.12.0.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kidentitymanagement-15.11.90.tar.xz";
-      sha256 = "19qx3g25nw81fr2izzs52mih352yrf47d7shdk51ivr31ch728cb";
-      name = "kidentitymanagement-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kidentitymanagement-15.12.0.tar.xz";
+      sha256 = "04x01w4lvn07nybsivzh0a44cf9axxn7k8m1gdwhynqd4pjlsv4h";
+      name = "kidentitymanagement-15.12.0.tar.xz";
     };
   };
   kig = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kig-15.11.90.tar.xz";
-      sha256 = "1j678j0csm1xjk1yx38ml9929q9mxq8rnwpdybxfh40ckqw62qk4";
-      name = "kig-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kig-15.12.0.tar.xz";
+      sha256 = "00163mm6ac3njw1farwm4rml1c9pkxp0583w10siwq7sfz28kx72";
+      name = "kig-15.12.0.tar.xz";
     };
   };
   kigo = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kigo-15.11.90.tar.xz";
-      sha256 = "14dh86wwmxk3xpcvar7msx7rd6czqmm54ddr464p0i2r1vr9r1xg";
-      name = "kigo-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kigo-15.12.0.tar.xz";
+      sha256 = "15r298wxxl2ja6awmsvdxjrkp02hb70q097ry5vg2cmbay96drkj";
+      name = "kigo-15.12.0.tar.xz";
     };
   };
   killbots = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/killbots-15.11.90.tar.xz";
-      sha256 = "1rv0m7a4v8bypzwghfzir0gnh8q3l0ql5m88q3796dms3xdsksdf";
-      name = "killbots-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/killbots-15.12.0.tar.xz";
+      sha256 = "1kgs427jxdg7kl7vp7a4ycf2bcpr3dcbyaimyi0c77vcsa9n3jq5";
+      name = "killbots-15.12.0.tar.xz";
     };
   };
   kimap = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kimap-15.11.90.tar.xz";
-      sha256 = "1x26xxkiz6a60dh84r8fbpb99lacpwi9rvsv77wk54nm8anzwr4l";
-      name = "kimap-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kimap-15.12.0.tar.xz";
+      sha256 = "0xc3dki8qxwax89ic2qxc6kwxxc45fyg6lchm0j0n1b7h2z0d1km";
+      name = "kimap-15.12.0.tar.xz";
     };
   };
   kio-extras = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kio-extras-15.11.90.tar.xz";
-      sha256 = "1pgvbxkx6asclbfv450x6ih9g84gwxd21gkp7s2xbya9c22445wf";
-      name = "kio-extras-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kio-extras-15.12.0.tar.xz";
+      sha256 = "0l697zllgd1myhabsj0sg4yrk1qlhap80r82im7lil48nzj9lh77";
+      name = "kio-extras-15.12.0.tar.xz";
     };
   };
   kiriki = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kiriki-15.11.90.tar.xz";
-      sha256 = "0v9d2gkgk3ad8p40k5qdczxypqziaghr7fxq54cs2cpf2mkir95b";
-      name = "kiriki-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kiriki-15.12.0.tar.xz";
+      sha256 = "0xfg70wd93hqzlvdaarv2nni35641gyp9in9k0fr17q7h8znpmak";
+      name = "kiriki-15.12.0.tar.xz";
     };
   };
   kiten = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kiten-15.11.90.tar.xz";
-      sha256 = "0xmcga41bcg5map804jqaag4z7w4i1dffy7pn3hx7hyqyk0wdad7";
-      name = "kiten-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kiten-15.12.0.tar.xz";
+      sha256 = "194f85p7kg0z2jd5r229nawzqi091c4giwms99hf0dj9sl0mga3r";
+      name = "kiten-15.12.0.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kjumpingcube-15.11.90.tar.xz";
-      sha256 = "052ig7xf5q3f0cwn9khh9pm51n527iv4659nphg81hl2cx7cxn21";
-      name = "kjumpingcube-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kjumpingcube-15.12.0.tar.xz";
+      sha256 = "0zhl528h38x64r1mq0bjmh67487np3izcfij6d1w603mabhp146n";
+      name = "kjumpingcube-15.12.0.tar.xz";
     };
   };
   kldap = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kldap-15.11.90.tar.xz";
-      sha256 = "1rqgypkk0l1f8wc3wkd5bwpifpgd9411lkqw9qv748jvnxwyz4hm";
-      name = "kldap-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kldap-15.12.0.tar.xz";
+      sha256 = "110pfp650w2ll02xcc0wb7d0fj3bp88k4l1mnyad0xw9acsd2l8r";
+      name = "kldap-15.12.0.tar.xz";
     };
   };
   klettres = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/klettres-15.11.90.tar.xz";
-      sha256 = "01qkhnbjqlr8zvr4w835kvgxn5vnnrvb1g2c4cvbnj6093p583h7";
-      name = "klettres-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/klettres-15.12.0.tar.xz";
+      sha256 = "016hnl7pihikanapn79qj49q5fc3pgx7pdmqhs8v6kqic20wgrj1";
+      name = "klettres-15.12.0.tar.xz";
     };
   };
   klickety = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/klickety-15.11.90.tar.xz";
-      sha256 = "0apl56jcvjk67qy05nyn0mq9pakj6vqfw9k1sgzpcx1nppzn0whp";
-      name = "klickety-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/klickety-15.12.0.tar.xz";
+      sha256 = "092x764bflnwjlmw4mdzpi4q6i206axy711h3fibkdlmnir7yj9w";
+      name = "klickety-15.12.0.tar.xz";
     };
   };
   klines = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/klines-15.11.90.tar.xz";
-      sha256 = "07dbf0dwabwd6hckbgdxj2a5wfv5ikc6slmf907ba7v82bhkhxas";
-      name = "klines-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/klines-15.12.0.tar.xz";
+      sha256 = "0qs93fl1snsycbzy074xx96p5s29fjs8qwz84jz2qh1p7jb0kdn1";
+      name = "klines-15.12.0.tar.xz";
     };
   };
   kmag = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kmag-15.11.90.tar.xz";
-      sha256 = "07ysgxjahs8r2cni0fy9sidig2sm980rrihl12g75n1v9v10km7y";
-      name = "kmag-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kmag-15.12.0.tar.xz";
+      sha256 = "1bx65bz7j4ab3zmc4sl6j9hdp7bmr3287ly66n3bidyc9rn25w02";
+      name = "kmag-15.12.0.tar.xz";
     };
   };
   kmahjongg = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kmahjongg-15.11.90.tar.xz";
-      sha256 = "18g4ng4a5qf49cb54zbijcywkwazncqcqlq3148h0iib5q24ghpq";
-      name = "kmahjongg-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kmahjongg-15.12.0.tar.xz";
+      sha256 = "1m56qq98f344g9snnpfg1z26xnca6zr6av29i4fnx4p33hcbg9rx";
+      name = "kmahjongg-15.12.0.tar.xz";
     };
   };
   kmailtransport = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kmailtransport-15.11.90.tar.xz";
-      sha256 = "012ghx7hw6b72zpbgac4cak8azv12i556bvhywkhsw539zk4psqp";
-      name = "kmailtransport-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kmailtransport-15.12.0.tar.xz";
+      sha256 = "1v20v0cy34cpp559zcn5cbbqv6gxy60msmyar5dlyx2xxi7jrzrc";
+      name = "kmailtransport-15.12.0.tar.xz";
     };
   };
   kmbox = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kmbox-15.11.90.tar.xz";
-      sha256 = "13v3awx4qxdr7vnl1ngm9gs8n9jsk1rqg7fqhlj7daa4h4nvjzas";
-      name = "kmbox-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kmbox-15.12.0.tar.xz";
+      sha256 = "0kygxv69zcsf3zjdlnxcxbnbv2zdsx8n4z2ai4smdkwm3gp15h34";
+      name = "kmbox-15.12.0.tar.xz";
     };
   };
   kmime = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kmime-15.11.90.tar.xz";
-      sha256 = "0yn8x4zi5ra8ykcncy85s764skwcimskhs96jc8qzm8bcdd9pzpf";
-      name = "kmime-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kmime-15.12.0.tar.xz";
+      sha256 = "1gzir5bz2rbd24hwr9v7k6ri86ga5c7l1xgyr15pzdpa4q5nr975";
+      name = "kmime-15.12.0.tar.xz";
     };
   };
   kmines = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kmines-15.11.90.tar.xz";
-      sha256 = "1lyjpzfjz6pl1s38xj4186jpl29lvi063fvcmhi9dfny2nkmfa15";
-      name = "kmines-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kmines-15.12.0.tar.xz";
+      sha256 = "07pn7k9ls8h8xc4wap3zgrz2z0x4yf9krmb8qgjk7k5basr6bcmy";
+      name = "kmines-15.12.0.tar.xz";
     };
   };
   kmix = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kmix-15.11.90.tar.xz";
-      sha256 = "0gc0139xxw5rm00x8kqyqgkyr4yr48gb17a7x9hxf7qlwydjvvav";
-      name = "kmix-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kmix-15.12.0.tar.xz";
+      sha256 = "0cfs6xgj1yqv5ig8hx2m43a1yzjmbxkqhwj4gfpzl1anmhywmqz0";
+      name = "kmix-15.12.0.tar.xz";
     };
   };
   kmousetool = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kmousetool-15.11.90.tar.xz";
-      sha256 = "1dw7cnd40y1rigv033b6d6q140f56hd9cg1lsv3lg52pgfmdpa3n";
-      name = "kmousetool-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kmousetool-15.12.0.tar.xz";
+      sha256 = "08mbjbf4i9xfadblwrviq9l3hfc2l0zpfhv1v6a1piz1cijr3zlz";
+      name = "kmousetool-15.12.0.tar.xz";
     };
   };
   kmouth = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kmouth-15.11.90.tar.xz";
-      sha256 = "14xbxdrpyc12lgx0l66vfxicz5zy69g0dgljakvd10qhbk5bv7cd";
-      name = "kmouth-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kmouth-15.12.0.tar.xz";
+      sha256 = "1hxy6hk40s4kasv5qwhjhsq5k6lf2cfvvkwmh46rc3z7g6q02i10";
+      name = "kmouth-15.12.0.tar.xz";
     };
   };
   kmplot = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kmplot-15.11.90.tar.xz";
-      sha256 = "1dacdvcjkipbk30k3ad4slq50nlik57wg7pc9fj4dbkb22fkwq5q";
-      name = "kmplot-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kmplot-15.12.0.tar.xz";
+      sha256 = "0fs5zvpfb8plpijsibqygcqhwxx9h2aqjkcfha7lpi6wscb33j21";
+      name = "kmplot-15.12.0.tar.xz";
     };
   };
   knavalbattle = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/knavalbattle-15.11.90.tar.xz";
-      sha256 = "0rq5whawhc806kcn0lbssscfkgy8khw9bwxybkb9wl0ps6p3za65";
-      name = "knavalbattle-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/knavalbattle-15.12.0.tar.xz";
+      sha256 = "18idqx5nrfp3fwb1xjk1l4pf5wak1pmym87xvnwg4xbiv26gv6v9";
+      name = "knavalbattle-15.12.0.tar.xz";
     };
   };
   knetwalk = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/knetwalk-15.11.90.tar.xz";
-      sha256 = "0kp30yjpq84vzj8d4j1f9vzdh6j5rfg2kkzcxzy7xn6a56318c40";
-      name = "knetwalk-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/knetwalk-15.12.0.tar.xz";
+      sha256 = "1h7bqh83ykjhmv6xfn2wkq6ki7p1zpf7q18rypbchlkl8qm2q992";
+      name = "knetwalk-15.12.0.tar.xz";
     };
   };
   kolf = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kolf-15.11.90.tar.xz";
-      sha256 = "144cmzkw7dx4ylacmig5828346yyi0kcgn7058qpf9r42v4h06wi";
-      name = "kolf-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kolf-15.12.0.tar.xz";
+      sha256 = "0xbxvd1zwsqxsdnidizp83fydz42700bh9zp8wr4kymf6rjr43g4";
+      name = "kolf-15.12.0.tar.xz";
     };
   };
   kollision = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kollision-15.11.90.tar.xz";
-      sha256 = "10qparglgiqfbqfvs0r1272q0l8xcscpmv5d883ciss6d4ivw3mw";
-      name = "kollision-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kollision-15.12.0.tar.xz";
+      sha256 = "1d4msxppm4f01dmi5lmivx7rzn070clg1gcxknf05i2kdkrfsal0";
+      name = "kollision-15.12.0.tar.xz";
     };
   };
   kolourpaint = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kolourpaint-15.11.90.tar.xz";
-      sha256 = "0s7r2q97y3f7gdxpff0k1mlscgxz8d1jifpfvs728mwhn821vb3d";
-      name = "kolourpaint-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kolourpaint-15.12.0.tar.xz";
+      sha256 = "0931r80xdwxbqja59qrr9rsmkksyr2dimak2b757klsbnmpyb9kv";
+      name = "kolourpaint-15.12.0.tar.xz";
     };
   };
   kompare = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kompare-15.11.90.tar.xz";
-      sha256 = "1f1xs97b6llgi27gv6gd1zcv8bxkw1n46bl2rd0363n789ipdpx8";
-      name = "kompare-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kompare-15.12.0.tar.xz";
+      sha256 = "1cvigjqzzf7jinw69nxhx7n87wv6wf1rchfb0mcq86bhjfc8f5fi";
+      name = "kompare-15.12.0.tar.xz";
     };
   };
   konquest = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/konquest-15.11.90.tar.xz";
-      sha256 = "0f3hqk7lf1h7wbc4qvn6j662qw1g6vmrbr2995rar37bzr2x7g20";
-      name = "konquest-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/konquest-15.12.0.tar.xz";
+      sha256 = "1c87d6xjp2dz1s0r6pa7vcn5waw2m21i5z7r3mlcaj0gk4s8wmgj";
+      name = "konquest-15.12.0.tar.xz";
     };
   };
   konsole = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/konsole-15.11.90.tar.xz";
-      sha256 = "1xh5sw0qdffxs7rbxpai25p4ri7pf6n69c9f9d6zkrpwqrnbnyvn";
-      name = "konsole-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/konsole-15.12.0.tar.xz";
+      sha256 = "1mabhr3pm59558592gjkp6h1hsrna582lixy6rranrzh6mk9rswh";
+      name = "konsole-15.12.0.tar.xz";
     };
   };
   kontactinterface = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kontactinterface-15.11.90.tar.xz";
-      sha256 = "10lzs4pwcqhd58mpgiayi0z24x03z21fz1k56di37c40p829v50m";
-      name = "kontactinterface-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kontactinterface-15.12.0.tar.xz";
+      sha256 = "0n934mrm8kn1b8kqf51xv9ax0b7jfi9729rvnjr0mblpj506bnzq";
+      name = "kontactinterface-15.12.0.tar.xz";
     };
   };
   kopete = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kopete-15.11.90.tar.xz";
-      sha256 = "0f8xazwhvi7jarx4rnlw9sggvdy9a02577919f5prvm7cp29k0g8";
-      name = "kopete-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kopete-15.12.0.tar.xz";
+      sha256 = "0c3cydhaa20mcz2g8d3gcsrclfzsfwd6cqajsvh7ns5xjvkkw4g0";
+      name = "kopete-15.12.0.tar.xz";
     };
   };
   kpat = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kpat-15.11.90.tar.xz";
-      sha256 = "09fpnss71xg62crm6vw6iw16p7z6x8d39jn8ydwzp9dqw351x0dq";
-      name = "kpat-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kpat-15.12.0.tar.xz";
+      sha256 = "0nqv8pmarj0lf50f6szn20j05i2c238hk2nvslbazsqjyqcadm5s";
+      name = "kpat-15.12.0.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kpimtextedit-15.11.90.tar.xz";
-      sha256 = "06zicz9d0807vmqyryv19wmgnw2w2nvfrsp7ca74mzybi9j18rvh";
-      name = "kpimtextedit-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kpimtextedit-15.12.0.tar.xz";
+      sha256 = "1gvnnfkwj3qayb500xhja1x467j3qrj9bgcjvkdrwbgg3s82pias";
+      name = "kpimtextedit-15.12.0.tar.xz";
     };
   };
   kppp = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kppp-15.11.90.tar.xz";
-      sha256 = "1q332n00fak1jz3ksn1fnyvyi9mz80h9ylzgn8r9mr7v7lpz5x3r";
-      name = "kppp-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kppp-15.12.0.tar.xz";
+      sha256 = "07x1603sfgxjd51dwrdwd1gwwypklbzib9wxi8r6d24f1mgiv9c1";
+      name = "kppp-15.12.0.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kqtquickcharts-15.11.90.tar.xz";
-      sha256 = "1slyjj7np7k70ddrnw6clqzpwfdci722vsgxzwsripgwcdk7915x";
-      name = "kqtquickcharts-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kqtquickcharts-15.12.0.tar.xz";
+      sha256 = "1rp1kg8mm5p9h4h8n9js5l0xvvhiqbca2hbaywckr1ckwwiy16is";
+      name = "kqtquickcharts-15.12.0.tar.xz";
     };
   };
   krdc = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/krdc-15.11.90.tar.xz";
-      sha256 = "0qsm3m8ry07lkqkbbk5wy2b7vnaamdmgqvcbv193fnj2w62gcfmi";
-      name = "krdc-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/krdc-15.12.0.tar.xz";
+      sha256 = "00q8lddqabbkb5lscsxq7sqny07zi1l449vhrahjxygqjivzrif8";
+      name = "krdc-15.12.0.tar.xz";
     };
   };
   kremotecontrol = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kremotecontrol-15.11.90.tar.xz";
-      sha256 = "0kapm1kmr4pwy4qaz4rsh22rji4w9nz2a79gmzcdkq51srs6iv7f";
-      name = "kremotecontrol-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kremotecontrol-15.12.0.tar.xz";
+      sha256 = "1vlzrc9p4icw4rniwhnjqw75h7r43n70rbbjmlir2py7cxybgmip";
+      name = "kremotecontrol-15.12.0.tar.xz";
     };
   };
   kreversi = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kreversi-15.11.90.tar.xz";
-      sha256 = "0swmh832irdg1dxdy0kvvn2ph4ic9yis15v3bf95rl0vbhz3892w";
-      name = "kreversi-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kreversi-15.12.0.tar.xz";
+      sha256 = "09zbbvpllx4q2q1x0c5m1924a7vf8m0x55qb670fnx9cgybygvdm";
+      name = "kreversi-15.12.0.tar.xz";
     };
   };
   krfb = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/krfb-15.11.90.tar.xz";
-      sha256 = "17rj7hgqm0w5s05g35mnsjdp12vxmrx1kzg4iiwa4x74fhhahgcd";
-      name = "krfb-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/krfb-15.12.0.tar.xz";
+      sha256 = "1zi84gzy7k7rvn9z5anphgqjnv19sb4kls2gw483isc6dp5xlrm7";
+      name = "krfb-15.12.0.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kross-interpreters-15.11.90.tar.xz";
-      sha256 = "0wbbfxfa7i8brrpah2a3w01jljwlfpznbw1biayq4m2wh4s1zfbc";
-      name = "kross-interpreters-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kross-interpreters-15.12.0.tar.xz";
+      sha256 = "0ycs9agc872l1kcbcbhibyyv8xznww8qazh5z2db1w3c0380g4hv";
+      name = "kross-interpreters-15.12.0.tar.xz";
     };
   };
   kruler = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kruler-15.11.90.tar.xz";
-      sha256 = "1frrinlkc9pp7y99jf5xlrzphh00i68jdxpgkqjfmsdf1ifm3xp1";
-      name = "kruler-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kruler-15.12.0.tar.xz";
+      sha256 = "1gzbsl6xw5x5kcf52gal8f07rxz2xilr541j14isp5qnl1qlym6p";
+      name = "kruler-15.12.0.tar.xz";
     };
   };
   ksaneplugin = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ksaneplugin-15.11.90.tar.xz";
-      sha256 = "1vkbbpack87rg20ab4byp8hgwgi7dws375lk6pkx29gq091blnby";
-      name = "ksaneplugin-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ksaneplugin-15.12.0.tar.xz";
+      sha256 = "1zwdxa91j6yh5607aawg1jcn02fnp17ydf2q0fzq5211b0ly6hvf";
+      name = "ksaneplugin-15.12.0.tar.xz";
     };
   };
   kscd = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kscd-15.11.90.tar.xz";
-      sha256 = "1c7rq1p7n2p15yl21x9pmd80w3b7zl4k839jw8i02aidllbkm252";
-      name = "kscd-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kscd-15.12.0.tar.xz";
+      sha256 = "1x0pw2cbkm4x9phb0j4ac9kc5w6ikvhz2a4bf5p1asidpcd0vfw0";
+      name = "kscd-15.12.0.tar.xz";
     };
   };
   kshisen = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kshisen-15.11.90.tar.xz";
-      sha256 = "0hl0xbf6s44rjwk34kvm4l2i91w4yd60pcxc7hqc9aq5mwmdxwqn";
-      name = "kshisen-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kshisen-15.12.0.tar.xz";
+      sha256 = "1azqrg8268557wa7y4l4z667pvgk40nzn9cq5h7i2s6spqbirj1a";
+      name = "kshisen-15.12.0.tar.xz";
     };
   };
   ksirk = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ksirk-15.11.90.tar.xz";
-      sha256 = "0wpjwp5p9hna0n3dp5x0pjx18pq16vvhmq84sbar7qm289v5j6si";
-      name = "ksirk-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ksirk-15.12.0.tar.xz";
+      sha256 = "04pyppz7pnj8ivlv2aqdjawcjlgbra7zxdsmbb1f7x1il0hdwwhy";
+      name = "ksirk-15.12.0.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ksnakeduel-15.11.90.tar.xz";
-      sha256 = "020sm6vff3zx36cx8h24y51a8r68h2h354j4p33wanmj8w3lsjdy";
-      name = "ksnakeduel-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ksnakeduel-15.12.0.tar.xz";
+      sha256 = "1pmk7v8djcq3jkw77g074xi5j7sds6nn0y87vxl7fpldn7xj1msh";
+      name = "ksnakeduel-15.12.0.tar.xz";
     };
   };
   kspaceduel = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kspaceduel-15.11.90.tar.xz";
-      sha256 = "0hs4yxp3zhxhrlq3wrl0kgiamwlamyyd70h5xpqcvl8kfqavggik";
-      name = "kspaceduel-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kspaceduel-15.12.0.tar.xz";
+      sha256 = "14z3wgzjdc28a4rkv99r9m4am9qprnf3m8sgdgjcvq478308z2qc";
+      name = "kspaceduel-15.12.0.tar.xz";
     };
   };
   ksquares = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ksquares-15.11.90.tar.xz";
-      sha256 = "0zqb0xlmp3k9s0i6iyd55dp99z2vglnjnwib49vrkh0rmbq3xcn9";
-      name = "ksquares-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ksquares-15.12.0.tar.xz";
+      sha256 = "1w5z1j99gjizzd3zdym9q6frjfybyk4zjhvv8r788562j3qm1iiz";
+      name = "ksquares-15.12.0.tar.xz";
     };
   };
   kstars = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kstars-15.11.90.tar.xz";
-      sha256 = "0c5fx1z83plfkimnh7ykfq8a0zvivfbpw6j2m4ssi0bxlan9kphd";
-      name = "kstars-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kstars-15.12.0.tar.xz";
+      sha256 = "1qf0ir0s3bw7dxv74w88y4165s87ah8hi1ivwi4391wm1qkijm00";
+      name = "kstars-15.12.0.tar.xz";
     };
   };
   ksudoku = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ksudoku-15.11.90.tar.xz";
-      sha256 = "0qf7ia9pq6pv2hpwx4zs21w6bx38c9kman6i7qrbs09fd6chndf9";
-      name = "ksudoku-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ksudoku-15.12.0.tar.xz";
+      sha256 = "14m8alqgyc8lc4jmca3lfgw4lhigj7xy7ibyilc7d5ql9fwl8aqm";
+      name = "ksudoku-15.12.0.tar.xz";
     };
   };
   ksystemlog = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ksystemlog-15.11.90.tar.xz";
-      sha256 = "1flpy7sssbl5mn0gzpx2053wncylj6ak89jx6gsldq16w5yf7qhr";
-      name = "ksystemlog-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ksystemlog-15.12.0.tar.xz";
+      sha256 = "1gqarafcn6j0ingkdn5mnwcv3y7rw6i564dmwjsncn3jsk4217v2";
+      name = "ksystemlog-15.12.0.tar.xz";
     };
   };
   kteatime = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kteatime-15.11.90.tar.xz";
-      sha256 = "07zpjx4nilp3ldnbh9rx8y70xdpbjfhrdc2drg87z2ywrf8kmv64";
-      name = "kteatime-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kteatime-15.12.0.tar.xz";
+      sha256 = "089gpi9gd0gk5pmikziz8jgzjvm2n60bmiyv13w955dsldqr04bv";
+      name = "kteatime-15.12.0.tar.xz";
     };
   };
   ktimer = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktimer-15.11.90.tar.xz";
-      sha256 = "0xgkan0a4gz37vqby8hjra0jylma8l586dr38gf8blm8vc4qw58g";
-      name = "ktimer-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktimer-15.12.0.tar.xz";
+      sha256 = "1zjv9nqx8ij66r2ig7ran9wzlffiw13kyjili4mxyvlg1gq2piwc";
+      name = "ktimer-15.12.0.tar.xz";
     };
   };
   ktnef = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktnef-15.11.90.tar.xz";
-      sha256 = "136hb86lp4qd9kzm63876gf9wllqh6mkciqq9lflrc1f4csy3h3l";
-      name = "ktnef-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktnef-15.12.0.tar.xz";
+      sha256 = "15qyvyqww4fhhwb6ms0wakvs7lxi7pgljyjw9vxc73ppmn3i69ps";
+      name = "ktnef-15.12.0.tar.xz";
     };
   };
   ktouch = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktouch-15.11.90.tar.xz";
-      sha256 = "0fa2zlk1546xgv5q9nbcymfpizrppllla1yhm46fh1rrhxv8spaw";
-      name = "ktouch-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktouch-15.12.0.tar.xz";
+      sha256 = "1yh9jdl45vq99ra9lp759c6gh4zs8s9nnb58f3kbhhqn8sphw4qx";
+      name = "ktouch-15.12.0.tar.xz";
     };
   };
   ktp-accounts-kcm = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktp-accounts-kcm-15.11.90.tar.xz";
-      sha256 = "1gcj320221h7b3c20vcpbgqpgw61zfw3zf9ryl1b3cxdfnvqnzzl";
-      name = "ktp-accounts-kcm-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktp-accounts-kcm-15.12.0.tar.xz";
+      sha256 = "1az0048wzq1kx2c4si4k2470mpskcan904l4biqflqsdy2zfg7rj";
+      name = "ktp-accounts-kcm-15.12.0.tar.xz";
     };
   };
   ktp-approver = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktp-approver-15.11.90.tar.xz";
-      sha256 = "1gi72mj8p9rq051hdj574mr51445nzl3wpcb2az145igbdyh97d4";
-      name = "ktp-approver-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktp-approver-15.12.0.tar.xz";
+      sha256 = "0gcyvkrpj91hvyzvgk4anj51xni6xzp9vb6cb6afp2g72nvhzqsm";
+      name = "ktp-approver-15.12.0.tar.xz";
     };
   };
   ktp-auth-handler = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktp-auth-handler-15.11.90.tar.xz";
-      sha256 = "042p5s416a4208wksvqzhh2cwxncgh0vljp45i2isy7bcxdcqnan";
-      name = "ktp-auth-handler-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktp-auth-handler-15.12.0.tar.xz";
+      sha256 = "00ipr6936j0iwdy9c6r1x57was9f7g17sh5r5nb1fgdk0rfvnpm4";
+      name = "ktp-auth-handler-15.12.0.tar.xz";
     };
   };
   ktp-common-internals = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktp-common-internals-15.11.90.tar.xz";
-      sha256 = "0lxd4brfv1ib9y9pgs5dig18pmsqpj9php785xj2n3lpqjjmyw9z";
-      name = "ktp-common-internals-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktp-common-internals-15.12.0.tar.xz";
+      sha256 = "11ad84y8x4nac9f5bqzwhmwjigdx69z2zfiwfjzxv6fjkf02gz2m";
+      name = "ktp-common-internals-15.12.0.tar.xz";
     };
   };
   ktp-contact-list = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktp-contact-list-15.11.90.tar.xz";
-      sha256 = "1x40rx4xhcznhhhb0lmr860hdspr0jj5kjd8kl9si2rb8355ddpq";
-      name = "ktp-contact-list-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktp-contact-list-15.12.0.tar.xz";
+      sha256 = "0l1k1spnsf8s3h6ivamihl3bfwhy5y4f0jv44nr2qlk370ip404c";
+      name = "ktp-contact-list-15.12.0.tar.xz";
     };
   };
   ktp-contact-runner = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktp-contact-runner-15.11.90.tar.xz";
-      sha256 = "0fshmq6m3w3srwzy42p4sxl6ha94950b4mz7jv9gijr6z9gjm4hf";
-      name = "ktp-contact-runner-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktp-contact-runner-15.12.0.tar.xz";
+      sha256 = "17vkp9idmywbrxjlrmaxkhv75iv1nqfqvmgisxdi1rv224rayif3";
+      name = "ktp-contact-runner-15.12.0.tar.xz";
     };
   };
   ktp-desktop-applets = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktp-desktop-applets-15.11.90.tar.xz";
-      sha256 = "1nn1kmx6dxcpfra98d9nk9y942s0jcivl35fx4r1wwa33ky33sch";
-      name = "ktp-desktop-applets-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktp-desktop-applets-15.12.0.tar.xz";
+      sha256 = "01pnr2nvlz1hg4s6w1xlxi42k1m53k0zlzzjjw0hzpjyjvvqybpw";
+      name = "ktp-desktop-applets-15.12.0.tar.xz";
     };
   };
   ktp-filetransfer-handler = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktp-filetransfer-handler-15.11.90.tar.xz";
-      sha256 = "0mq5s3fwb865jd0a6yw0cvipbia2bnhqs1h9ybsxs03q9ywwdfnk";
-      name = "ktp-filetransfer-handler-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktp-filetransfer-handler-15.12.0.tar.xz";
+      sha256 = "0hq1jws3fknl0xsy4j4i72af0s700l065ikfcjlmqfkmr9kvgf3j";
+      name = "ktp-filetransfer-handler-15.12.0.tar.xz";
     };
   };
   ktp-kded-module = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktp-kded-module-15.11.90.tar.xz";
-      sha256 = "1mrrx8kl5i7gcb21mqy18iycz34hdzlg236hgk3pbv7ykwrwxibq";
-      name = "ktp-kded-module-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktp-kded-module-15.12.0.tar.xz";
+      sha256 = "0cmgcfg3aw9dqjf6x0vb040mji4wfp8fxrs89916hhh7icavcab7";
+      name = "ktp-kded-module-15.12.0.tar.xz";
     };
   };
   ktp-send-file = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktp-send-file-15.11.90.tar.xz";
-      sha256 = "0kfh389zwp8ckkjcs24ffzmxhzxb73jdpcjd9iyb0xzrhc2n8gpl";
-      name = "ktp-send-file-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktp-send-file-15.12.0.tar.xz";
+      sha256 = "1rasdrdydv5mmq2nkgb5nflklid02pbwb2kff6dfkz45xbsjirqa";
+      name = "ktp-send-file-15.12.0.tar.xz";
     };
   };
   ktp-text-ui = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktp-text-ui-15.11.90.tar.xz";
-      sha256 = "1jx9s356z2yrz9ir6xhf7qyllnr2yqby9cpchsb5fkhy4g4dfs6j";
-      name = "ktp-text-ui-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktp-text-ui-15.12.0.tar.xz";
+      sha256 = "1hzsgl9rcvqsadvaksiqg6cfrgds2w5pxq4s0i1swqmssxnlvnhl";
+      name = "ktp-text-ui-15.12.0.tar.xz";
     };
   };
   ktuberling = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/ktuberling-15.11.90.tar.xz";
-      sha256 = "0im0qypwysznjgam115bnqbqsa0rk2z29mwh173lv4gy6dpiyrl4";
-      name = "ktuberling-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/ktuberling-15.12.0.tar.xz";
+      sha256 = "0sp4hbqi84b2ndavc19jnij76s8x06hz4sg8rjlbk3v86d7gsh7y";
+      name = "ktuberling-15.12.0.tar.xz";
     };
   };
   kturtle = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kturtle-15.11.90.tar.xz";
-      sha256 = "1hqp0cdk2gjrfyjwqmd7r4d8ghwwvz61z6yal8bwidam3dll6p63";
-      name = "kturtle-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kturtle-15.12.0.tar.xz";
+      sha256 = "04xa4rr03gr3qbb45ab1paq4jxq297xdg8gmg47mzl81i803hxcl";
+      name = "kturtle-15.12.0.tar.xz";
     };
   };
   kubrick = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kubrick-15.11.90.tar.xz";
-      sha256 = "0w3184cv8qi0q61ba8hlkj05vbzgpi3rl5sfqyk3wv86vl7vr31d";
-      name = "kubrick-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kubrick-15.12.0.tar.xz";
+      sha256 = "0p4y9q6f7l6hmk8ip84wbm30p1w8mk54i65gqb3qrbqyxgrw3bdp";
+      name = "kubrick-15.12.0.tar.xz";
     };
   };
   kuser = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kuser-15.11.90.tar.xz";
-      sha256 = "18033k08p9qmzg1q4s9wi4rv1kb4c19byvkylmkgab48i2ksp946";
-      name = "kuser-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kuser-15.12.0.tar.xz";
+      sha256 = "1hhglba2jxy56aziyy45d0g5mn2fadn092j6qd81d91qpp41syf5";
+      name = "kuser-15.12.0.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kwalletmanager-15.11.90.tar.xz";
-      sha256 = "0h9a2jy4sbpys3frx55gi1zj8r5ysg55lj2bckmd6f3pk9z7h38b";
-      name = "kwalletmanager-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kwalletmanager-15.12.0.tar.xz";
+      sha256 = "1sb1dq7ngvy0mmjm2dch05d5iifw49kvvdxqz1xhycy7ld09a9nf";
+      name = "kwalletmanager-15.12.0.tar.xz";
     };
   };
   kwordquiz = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/kwordquiz-15.11.90.tar.xz";
-      sha256 = "1zlq2m2y3z2s1rw74gb7rgwrin4i449z3vqdglgxq6376rzffvx7";
-      name = "kwordquiz-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/kwordquiz-15.12.0.tar.xz";
+      sha256 = "0mswx58i3zcwzf8m424vsh1rck4vmbjjsy98adyyhhj0szr356sf";
+      name = "kwordquiz-15.12.0.tar.xz";
     };
   };
   libkcddb = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/libkcddb-15.11.90.tar.xz";
-      sha256 = "0dsnfkhmwvhp56adh07r1pl3m7045na9xmz065ykmnfb8s4czqyv";
-      name = "libkcddb-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/libkcddb-15.12.0.tar.xz";
+      sha256 = "1n40p6byankdwlm2097pnn3lx1hkxhxpr9fw4mjwc40h0185yzl7";
+      name = "libkcddb-15.12.0.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/libkcompactdisc-15.11.90.tar.xz";
-      sha256 = "1rbhv1fl423swl93sm9vgmqvx1sd3m0337jcjdch3siw3wl1wfff";
-      name = "libkcompactdisc-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/libkcompactdisc-15.12.0.tar.xz";
+      sha256 = "1wpkhm3y499wllifqvbcgfypgkl81m0xbdbmji9drvhw59bj287h";
+      name = "libkcompactdisc-15.12.0.tar.xz";
     };
   };
   libkdcraw = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/libkdcraw-15.11.90.tar.xz";
-      sha256 = "0lsk89rdx9awsh4mv3m93z0556bmxb1yk68c6aqhryz2ggl6xkld";
-      name = "libkdcraw-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/libkdcraw-15.12.0.tar.xz";
+      sha256 = "10l3il1slpwk2djkgv5sh6mfv866mjlv7y799g2qx1kns6pkzf9k";
+      name = "libkdcraw-15.12.0.tar.xz";
     };
   };
   libkdeedu = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/libkdeedu-15.11.90.tar.xz";
-      sha256 = "13w3ar3lklbpzd4mg77hab1hqs30jxn5avfr841chp5wpdlr38l1";
-      name = "libkdeedu-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/libkdeedu-15.12.0.tar.xz";
+      sha256 = "07i5ibd1p0sxqhv4rc6hl88198nvnrxwhkfd36rfg44n3353gdvi";
+      name = "libkdeedu-15.12.0.tar.xz";
     };
   };
   libkdegames = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/libkdegames-15.11.90.tar.xz";
-      sha256 = "1rswaag39jy2qvr1c5p41crr3151i6wqrfrscvf3zgbfs33vgmv7";
-      name = "libkdegames-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/libkdegames-15.12.0.tar.xz";
+      sha256 = "1x3303lpks1bh5bpj4slhlqs1b2ajrdwgsipqxvy96qpdbj00lvv";
+      name = "libkdegames-15.12.0.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/libkeduvocdocument-15.11.90.tar.xz";
-      sha256 = "1gvrj0sw7v976r449q05i6syvcadcmbfvs51kbrz30dfshjlddrk";
-      name = "libkeduvocdocument-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/libkeduvocdocument-15.12.0.tar.xz";
+      sha256 = "0vpa5f3wgvxw2ib5sfngnl1wj1f8z1xq4qrgxs3qhfcl5ci4mcfz";
+      name = "libkeduvocdocument-15.12.0.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/libkexiv2-15.11.90.tar.xz";
-      sha256 = "1kwcxjqds68f37rml334swk0aawla0hia4bzyaf57yhwzd1v9vcj";
-      name = "libkexiv2-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/libkexiv2-15.12.0.tar.xz";
+      sha256 = "0gmaris7jjcq8990ccahs00k9yrik077kppxjh4l41ipr3g3kwn2";
+      name = "libkexiv2-15.12.0.tar.xz";
     };
   };
   libkface = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/libkface-15.11.90.tar.xz";
-      sha256 = "071nc8vr7rwwkfzcsmldqj2ycgn5y1mq990w21rf6i0iizilqsd9";
-      name = "libkface-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/libkface-15.12.0.tar.xz";
+      sha256 = "0zdvwzna9x9d9fdzs7nzrqsfiq6z2f11aj97xl3lhfryqcbwdfyj";
+      name = "libkface-15.12.0.tar.xz";
     };
   };
   libkgeomap = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/libkgeomap-15.11.90.tar.xz";
-      sha256 = "0is45slxb3arkrr1w56bc3ynvvdmlm8am92gpyl5pv915l4d4lbb";
-      name = "libkgeomap-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/libkgeomap-15.12.0.tar.xz";
+      sha256 = "0l4pfv5a2nq4s4m8xp0s08khlvzd97pfjr6ghlx4wrcygnsqwwy7";
+      name = "libkgeomap-15.12.0.tar.xz";
     };
   };
   libkipi = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/libkipi-15.11.90.tar.xz";
-      sha256 = "1kfyci0w2dxdsshkak1xffh7zy32j08p64i8nvfzmc92zrj1h1j4";
-      name = "libkipi-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/libkipi-15.12.0.tar.xz";
+      sha256 = "047ga97fapnk39xcz41c4l6hdvxh4f0zjajl9ll116c20whbi8g1";
+      name = "libkipi-15.12.0.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/libkmahjongg-15.11.90.tar.xz";
-      sha256 = "1lmdjcmx495c8f6idwxjjqdyzq4xlfdij6dmxqbnbjx4l398116r";
-      name = "libkmahjongg-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/libkmahjongg-15.12.0.tar.xz";
+      sha256 = "0dgvxc2v48j17n0b547h74w9g8v7n975szzr3bgwkxljkcw99zgc";
+      name = "libkmahjongg-15.12.0.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/libkomparediff2-15.11.90.tar.xz";
-      sha256 = "0xdbxzvfbn84gd70zabyvpq63szjxh1zbrdr46ahnh29m2cdk4x2";
-      name = "libkomparediff2-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/libkomparediff2-15.12.0.tar.xz";
+      sha256 = "1spxzl7a6blyfwndissf489dixndycwigcpav5qfdav00s20vbdx";
+      name = "libkomparediff2-15.12.0.tar.xz";
     };
   };
   libksane = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/libksane-15.11.90.tar.xz";
-      sha256 = "013h5lx93lz2n9il53dxaxx31n62vlmc884wfi40igkksbg5hm3v";
-      name = "libksane-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/libksane-15.12.0.tar.xz";
+      sha256 = "1262gvy61a07vgam4ws6vjy7q0d7pz9q05d24bcy0dqi6wvlsbwp";
+      name = "libksane-15.12.0.tar.xz";
     };
   };
   lokalize = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/lokalize-15.11.90.tar.xz";
-      sha256 = "0aw9j7fhni6wrkffjrv8biwsc85mzmcyx7fsm96whwf8xhcs8whp";
-      name = "lokalize-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/lokalize-15.12.0.tar.xz";
+      sha256 = "0nmqp78a2amgyiisvhqcpxjrvv1p3ssx4wg3gyqz9rw5x7yzh1v7";
+      name = "lokalize-15.12.0.tar.xz";
     };
   };
   lskat = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/lskat-15.11.90.tar.xz";
-      sha256 = "1n6dmc7vlq9n6wix9fbfnbixjikzpg4hzcqiz8q28qs3lv9kcmxs";
-      name = "lskat-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/lskat-15.12.0.tar.xz";
+      sha256 = "0nwbsfz6hi20rv8w1hm4lblwifmnyvdyv9icn5z8hlqf2wz0kn73";
+      name = "lskat-15.12.0.tar.xz";
     };
   };
   marble = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/marble-15.11.90.tar.xz";
-      sha256 = "0xxf7s36m5p88y0xs44j4fn867dfj0qzvhfaqp9drhwc604f4l2i";
-      name = "marble-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/marble-15.12.0.tar.xz";
+      sha256 = "01hdndic1k5f6fr75152adi0ph8q0ypxhj15yr02l7i2lcwzk9va";
+      name = "marble-15.12.0.tar.xz";
     };
   };
   mplayerthumbs = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/mplayerthumbs-15.11.90.tar.xz";
-      sha256 = "181brlsn21wyzjhb7krf6dx23n8fc2vbzxjz42v13lpvidzw85dk";
-      name = "mplayerthumbs-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/mplayerthumbs-15.12.0.tar.xz";
+      sha256 = "0ghqfcys8qkr7jm5g7i4753bisg6ah36f0i3bm437r27gf8jy2xk";
+      name = "mplayerthumbs-15.12.0.tar.xz";
     };
   };
   okteta = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/okteta-15.11.90.tar.xz";
-      sha256 = "1l0bpv2xv4l0ccddwg751lg91d9d4bsx3ri1ljp248rw1phgzhjl";
-      name = "okteta-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/okteta-15.12.0.tar.xz";
+      sha256 = "01fa1ai0c6ifh8gjzhv9jrmpr43h84bj17m22g8z3aa0yci25mfq";
+      name = "okteta-15.12.0.tar.xz";
     };
   };
   okular = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/okular-15.11.90.tar.xz";
-      sha256 = "0cismifga8difq4s5xxh05cjwfck6a2v3qmijrndy4s442cyhlr6";
-      name = "okular-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/okular-15.12.0.tar.xz";
+      sha256 = "17bbns5r43h05say0drqyc9w1lfm8vwsqrknaj16cgd2kz23rxwq";
+      name = "okular-15.12.0.tar.xz";
     };
   };
   palapeli = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/palapeli-15.11.90.tar.xz";
-      sha256 = "09vihdgm05kd61mgwdy50l6ir7s3knngfm3ywf6l6q40bsv3caz4";
-      name = "palapeli-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/palapeli-15.12.0.tar.xz";
+      sha256 = "18c70brh5gw2rnl4xwxa32avcyv5nmj8q2l826ah9gbx74y0ffjw";
+      name = "palapeli-15.12.0.tar.xz";
     };
   };
   parley = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/parley-15.11.90.tar.xz";
-      sha256 = "08wzvdkhrj8mp38dl0r2n56xi4vcgbsxsfbislfk1b5c5dkzm00d";
-      name = "parley-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/parley-15.12.0.tar.xz";
+      sha256 = "0sj5mgbj77p0kj1nylnrjr010nw53a0x3lqfbhxmv09bhszpfnqs";
+      name = "parley-15.12.0.tar.xz";
     };
   };
   picmi = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/picmi-15.11.90.tar.xz";
-      sha256 = "1w19b3c566p8gsz94gl9ld2f0ck6izaq84rcirmkiah5yg2hjxvi";
-      name = "picmi-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/picmi-15.12.0.tar.xz";
+      sha256 = "02p2c14bis99f1ylkdclk95awx6b87n2ln555dyy2m3sf7pjdllg";
+      name = "picmi-15.12.0.tar.xz";
     };
   };
   poxml = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/poxml-15.11.90.tar.xz";
-      sha256 = "1gcih023rdjabx061vqc0hrjnbyqpwx8wrcjaznwdl42kmkjbdjn";
-      name = "poxml-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/poxml-15.12.0.tar.xz";
+      sha256 = "0l5y2a68yikwjp83c65wyb589yf6jxlj3432wcrj3zkx46l8rwd0";
+      name = "poxml-15.12.0.tar.xz";
     };
   };
   print-manager = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/print-manager-15.11.90.tar.xz";
-      sha256 = "0ayl181d507yfgr1cqb49ih5394hjqm3kda59217jg0q9cjnfclc";
-      name = "print-manager-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/print-manager-15.12.0.tar.xz";
+      sha256 = "09vfs3gj46asyqq1dxwil4rvd7pm0svbq4kfj76s0b4likmwn34b";
+      name = "print-manager-15.12.0.tar.xz";
     };
   };
   rocs = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/rocs-15.11.90.tar.xz";
-      sha256 = "1mpnk6bazn3255fi0q5licq5gggwb8vgwnq35l16h6fl8v92fd43";
-      name = "rocs-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/rocs-15.12.0.tar.xz";
+      sha256 = "1sgf2ppiwj7yn1yc08lvrd0pfrdfyaxjm1hm5c7mbz2bfz48mv6v";
+      name = "rocs-15.12.0.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/signon-kwallet-extension-15.11.90.tar.xz";
-      sha256 = "0l532904s209r9667vb566gm64z4ij7pzkr9m4x8hgk0cj72pygx";
-      name = "signon-kwallet-extension-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/signon-kwallet-extension-15.12.0.tar.xz";
+      sha256 = "17wwdxyv7w8y7v6kl23czg1ffbhx9yv5siln923zw52wvfd23gwb";
+      name = "signon-kwallet-extension-15.12.0.tar.xz";
     };
   };
   spectacle = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/spectacle-15.11.90.tar.xz";
-      sha256 = "16d6rg6fi5myb8hndj6xdcpwk8km4dnwqz2i5mfxzs29v2lgwmwl";
-      name = "spectacle-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/spectacle-15.12.0.tar.xz";
+      sha256 = "0ynffi4k52g1wgdqgswdn4q48zv2z2wa9k7l34m2kqs4qlwlffrh";
+      name = "spectacle-15.12.0.tar.xz";
     };
   };
   step = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/step-15.11.90.tar.xz";
-      sha256 = "05dik7s4g0amw4bxk3kmfc19yfvd24qd1yxvs9w68bwdsikwwxix";
-      name = "step-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/step-15.12.0.tar.xz";
+      sha256 = "050nk1kqwjl687x2fd1zslpsjibkq6qsjl61naslrp58xsvninnl";
+      name = "step-15.12.0.tar.xz";
     };
   };
   svgpart = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/svgpart-15.11.90.tar.xz";
-      sha256 = "0pcb32bpp97iwa3cg4m0wcgsw6zvh00mgl5bmp7kildlsj5nal0c";
-      name = "svgpart-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/svgpart-15.12.0.tar.xz";
+      sha256 = "01lib7f7nngypxj3fz367fa4hikfh3v03405idsrqb80fm1jwwjr";
+      name = "svgpart-15.12.0.tar.xz";
     };
   };
   sweeper = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/sweeper-15.11.90.tar.xz";
-      sha256 = "1w3s7j0djggmlwgh5874n58ni8sx8dc348qm792p068d661mn1qz";
-      name = "sweeper-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/sweeper-15.12.0.tar.xz";
+      sha256 = "0p5lz1zzxsvy0frjzjhn1g8z60qy8ffb69qy6gnkzm5qz2b7c0gc";
+      name = "sweeper-15.12.0.tar.xz";
     };
   };
   syndication = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/syndication-15.11.90.tar.xz";
-      sha256 = "0f4bp5clqkl5kylz7agr85xazpvs83vmhk4qrkjz0brwfy9k9n8s";
-      name = "syndication-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/syndication-15.12.0.tar.xz";
+      sha256 = "1awsqsz2603iik7qajv8m19ygyyj16i5iyz24cp2dabxy5zhhn4i";
+      name = "syndication-15.12.0.tar.xz";
     };
   };
   umbrello = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/umbrello-15.11.90.tar.xz";
-      sha256 = "02byr3977hdckjps8460rjgaz7fs2rbbfki1mds0h6b1ih2nwwmf";
-      name = "umbrello-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/umbrello-15.12.0.tar.xz";
+      sha256 = "09lkqdialqvx3qgj25gx3wqyz2qfwgy27ahmlac0zg7grjpf0gf9";
+      name = "umbrello-15.12.0.tar.xz";
     };
   };
   zeroconf-ioslave = {
-    version = "15.11.90";
+    version = "15.12.0";
     src = fetchurl {
-      url = "${mirror}/unstable/applications/15.11.90/src/zeroconf-ioslave-15.11.90.tar.xz";
-      sha256 = "0ldbdfhmzf58is7ygs10if2kjajw77ngaiq7qgvz7b97ssvl8xm3";
-      name = "zeroconf-ioslave-15.11.90.tar.xz";
+      url = "${mirror}/stable/applications/15.12.0/src/zeroconf-ioslave-15.12.0.tar.xz";
+      sha256 = "1mly8j549yd1azc5g5clglypbadxngzml75wvi2irvwsvmzwshf7";
+      name = "zeroconf-ioslave-15.12.0.tar.xz";
     };
   };
 }
