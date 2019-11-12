From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kdeFrameworks: 5.62 -> 5.63
Date: Tue, 12 Nov 2019 19:36:41 +0000
Message-ID: <73304.patch.a3d98b7f5e32@nixpkgs.nixlore.dev>
In-Reply-To: <73304@nixpkgs.nixlore.dev>
References: <73304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73304/commits/a3d98b7f5e32a568df0c25be6d56bcc969efe6f0
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks/fetch.sh         |   2 +-
 .../libraries/kde-frameworks/srcs.nix         | 648 +++++++++---------
 2 files changed, 333 insertions(+), 317 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/fetch.sh b/pkgs/development/libraries/kde-frameworks/fetch.sh
index f06a515a83be..1827b311b64f 100644
--- a/pkgs/development/libraries/kde-frameworks/fetch.sh
+++ b/pkgs/development/libraries/kde-frameworks/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/frameworks/5.62/ )
+WGET_ARGS=( https://download.kde.org/stable/frameworks/5.63/ )
diff --git a/pkgs/development/libraries/kde-frameworks/srcs.nix b/pkgs/development/libraries/kde-frameworks/srcs.nix
index 6a7c7bc0c9c4..5189b93425a2 100644
--- a/pkgs/development/libraries/kde-frameworks/srcs.nix
+++ b/pkgs/development/libraries/kde-frameworks/srcs.nix
@@ -3,635 +3,651 @@
 
 {
   attica = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/attica-5.62.0.tar.xz";
-      sha256 = "86b5388c93dd3375dbdca23b20d539af5ed9516f6a573e32549baac3200d029f";
-      name = "attica-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/attica-5.63.0.tar.xz";
+      sha256 = "c064af18478386da6a8eee16a9af626e300a4f0d1755b1598c910e2628977a37";
+      name = "attica-5.63.0.tar.xz";
     };
   };
   baloo = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/baloo-5.62.0.tar.xz";
-      sha256 = "454e6808a5fe523785e5e67b7c0453fd1b6c42035aaf8084c39ad30bcbbc8d1a";
-      name = "baloo-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/baloo-5.63.0.tar.xz";
+      sha256 = "90ad2f2e13a33b74030fb4b26e46aa699525009efe30cf0c09283dfa52d818e2";
+      name = "baloo-5.63.0.tar.xz";
     };
   };
   bluez-qt = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/bluez-qt-5.62.0.tar.xz";
-      sha256 = "545a6c76042a077f04b0a6c2b8dfbe3b5b1a582edaae4454d7a57c06ab033715";
-      name = "bluez-qt-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/bluez-qt-5.63.0.tar.xz";
+      sha256 = "b0114b2f0605973b67cdc89ab2037a78d088abecab28597364352df859aa2a9d";
+      name = "bluez-qt-5.63.0.tar.xz";
     };
   };
   breeze-icons = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/breeze-icons-5.62.0.tar.xz";
-      sha256 = "5858100f1a87dc865f44cde159aaee025ec46f894f544c75086ea0e8f9555951";
-      name = "breeze-icons-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/breeze-icons-5.63.0.tar.xz";
+      sha256 = "25a5b55e5be0fc3df837e0dd8f6721bfcbb30ed94be6ac92c88523485ba2719e";
+      name = "breeze-icons-5.63.0.tar.xz";
     };
   };
   extra-cmake-modules = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/extra-cmake-modules-5.62.0.tar.xz";
-      sha256 = "e07acfecef1b4c7a481a253b58b75072a4f887376301108ed2c753b5002adcd4";
-      name = "extra-cmake-modules-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/extra-cmake-modules-5.63.0.tar.xz";
+      sha256 = "79926a0a2c6f5aa760a5a63209a7cad641476591b9bf4e51819f4fb752280792";
+      name = "extra-cmake-modules-5.63.0.tar.xz";
     };
   };
   frameworkintegration = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/frameworkintegration-5.62.0.tar.xz";
-      sha256 = "0d43d6cd008359eac4840c8b6e12d2b17eeb53c95111af1f7e8ca6ae8e6aca2c";
-      name = "frameworkintegration-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/frameworkintegration-5.63.0.tar.xz";
+      sha256 = "a080657c5fae216b596dd04cca7d0b1eb4b959264b788c08c22272fd2d351659";
+      name = "frameworkintegration-5.63.0.tar.xz";
     };
   };
   kactivities = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kactivities-5.62.0.tar.xz";
-      sha256 = "b466b8921adad6d887f93f760634dfa344ae52df83c58dd7ae75174961def85b";
-      name = "kactivities-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kactivities-5.63.0.tar.xz";
+      sha256 = "fa08c5de949efc6ec972c0e0e2234d445ed88e0df30fa9b683891025fec9050e";
+      name = "kactivities-5.63.0.tar.xz";
     };
   };
   kactivities-stats = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kactivities-stats-5.62.0.tar.xz";
-      sha256 = "e6850a59d2e3dd566c77aa2b2fdc684737634b59755dcc7de231b8b496acbc1a";
-      name = "kactivities-stats-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kactivities-stats-5.63.0.tar.xz";
+      sha256 = "85f817fd3380be1e4641cb280c1b56e697bd8eabf386784f1876da2b12f5eea0";
+      name = "kactivities-stats-5.63.0.tar.xz";
     };
   };
   kapidox = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kapidox-5.62.0.tar.xz";
-      sha256 = "6aa3928b26acc23f5271ba0591d64a55c342e36ae16094e09be1ef038538952f";
-      name = "kapidox-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kapidox-5.63.0.tar.xz";
+      sha256 = "29ccea641395a73a83c040a63aea25b14c7318352a6f9321c62b8cf32fcc9733";
+      name = "kapidox-5.63.0.tar.xz";
     };
   };
   karchive = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/karchive-5.62.0.tar.xz";
-      sha256 = "99980ebdc16dd9ac062fcfda0974c0ce894c09a395caf914518646ffdc48e3ca";
-      name = "karchive-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/karchive-5.63.0.tar.xz";
+      sha256 = "fa733531ddc6059eb92d4eaceb5b84177ee832e9303afdf229bf25da979ffe7a";
+      name = "karchive-5.63.0.tar.xz";
     };
   };
   kauth = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kauth-5.62.0.tar.xz";
-      sha256 = "31162621200df4b927719e34ce62004c51e79b9d785f9c3056c6902f80eeefe6";
-      name = "kauth-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kauth-5.63.0.tar.xz";
+      sha256 = "2c4917f0bb49f09b232aeda9d3282eef0e235124fab1dab0deeae2ae7a7df321";
+      name = "kauth-5.63.0.tar.xz";
     };
   };
   kbookmarks = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kbookmarks-5.62.0.tar.xz";
-      sha256 = "69318784fa5feaee3e60bb159fb6c827475a8ce28a74bedf5939ad592c29ea4f";
-      name = "kbookmarks-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kbookmarks-5.63.0.tar.xz";
+      sha256 = "5be8d8640f7a4519c25c55e59ea7a640ea48a2646560a0ea2c9ff95374153904";
+      name = "kbookmarks-5.63.0.tar.xz";
+    };
+  };
+  kcalendarcore = {
+    version = "5.63.0";
+    src = fetchurl {
+      url = "${mirror}/stable/frameworks/5.63/kcalendarcore-5.63.0.tar.xz";
+      sha256 = "43dfecd3dfd0f44ee3e0029613561822f3dd3b3145b52c4dd3e72b67dae518b3";
+      name = "kcalendarcore-5.63.0.tar.xz";
     };
   };
   kcmutils = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kcmutils-5.62.0.tar.xz";
-      sha256 = "93fd9b7b97cb4488f2007a4f518159129f0caafc05a004be56c87dd355870b1b";
-      name = "kcmutils-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kcmutils-5.63.0.tar.xz";
+      sha256 = "c8bc32268307656b73aaa9c5c28ba05c92bd5e8a85eaab1772a2e6e774b222e0";
+      name = "kcmutils-5.63.0.tar.xz";
     };
   };
   kcodecs = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kcodecs-5.62.0.tar.xz";
-      sha256 = "1b015be0200444f1ce18ecc5c05dbafde62575a8e094e48698b4b64f43f307b1";
-      name = "kcodecs-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kcodecs-5.63.0.tar.xz";
+      sha256 = "30214dcc48ac4214c4f0b7bb0e36174fd8de13d4e9cd210e41d4ff86e919b870";
+      name = "kcodecs-5.63.0.tar.xz";
     };
   };
   kcompletion = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kcompletion-5.62.0.tar.xz";
-      sha256 = "af774190ca1a0e4d335485548d6e5c1e02042a5d0e29a3c0db17c24e3656edec";
-      name = "kcompletion-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kcompletion-5.63.0.tar.xz";
+      sha256 = "4bc7458e44fe5fba0e18aa296236de4523acb47b51f73d5f0a8ca904def5ef81";
+      name = "kcompletion-5.63.0.tar.xz";
     };
   };
   kconfig = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kconfig-5.62.0.tar.xz";
-      sha256 = "fffe16924245e34d6267e67a6d425dc7b4fdab405968bffa4fff7bea5779bb51";
-      name = "kconfig-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kconfig-5.63.0.tar.xz";
+      sha256 = "6165d493323562026a0341c0e2fbad6a603fa7bd92353f7951844797f37640f9";
+      name = "kconfig-5.63.0.tar.xz";
     };
   };
   kconfigwidgets = {
-    version = "5.62.0";
+    version = "5.63.0";
+    src = fetchurl {
+      url = "${mirror}/stable/frameworks/5.63/kconfigwidgets-5.63.0.tar.xz";
+      sha256 = "e577c68523721cbdbe2f019098f382cdcd4db4c805fb68d86c2b7d6fb76b1d25";
+      name = "kconfigwidgets-5.63.0.tar.xz";
+    };
+  };
+  kcontacts = {
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kconfigwidgets-5.62.0.tar.xz";
-      sha256 = "6c10810725e0b109c96ddc2246ca1741bcae012296e31caf7b41167a04ae31d6";
-      name = "kconfigwidgets-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kcontacts-5.63.0.tar.xz";
+      sha256 = "10f0bb2cbcab33332830763a0f9313c0c5919c0d5dc974908965b24d68614577";
+      name = "kcontacts-5.63.0.tar.xz";
     };
   };
   kcoreaddons = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kcoreaddons-5.62.0.tar.xz";
-      sha256 = "3819e2792a2e61444e337cd1a4cbdc362c18810918376eefc30b203fbd160b41";
-      name = "kcoreaddons-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kcoreaddons-5.63.0.tar.xz";
+      sha256 = "4d6e76e2a191b7a4c5f46b4cf8ed14edee25eb4357a82b1dc8f4753d1d47c5f0";
+      name = "kcoreaddons-5.63.0.tar.xz";
     };
   };
   kcrash = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kcrash-5.62.0.tar.xz";
-      sha256 = "9fac9396212148aade4b59665ec1725fa76e229f24c46b601f066e0026eddd2c";
-      name = "kcrash-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kcrash-5.63.0.tar.xz";
+      sha256 = "8c3baa5143eb6927c9ed0b90183ab76ea880df016fd0482f73ca41e6fa5f83f6";
+      name = "kcrash-5.63.0.tar.xz";
     };
   };
   kdbusaddons = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kdbusaddons-5.62.0.tar.xz";
-      sha256 = "d32e0b16abcb2b1593a567b0ef12cfb94ec2f08e5b8a3ec56efac19b22ca0152";
-      name = "kdbusaddons-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kdbusaddons-5.63.0.tar.xz";
+      sha256 = "1b0ba356dd285b6785d14b91f17eb1bcb9c5c84f23ff5c8608954cb013cafc87";
+      name = "kdbusaddons-5.63.0.tar.xz";
     };
   };
   kdeclarative = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kdeclarative-5.62.0.tar.xz";
-      sha256 = "804bc6dd1848fe38b9160a680f3d9f9b67d47150ee9683b3d2c5a07b96a12e46";
-      name = "kdeclarative-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kdeclarative-5.63.0.tar.xz";
+      sha256 = "c873ab1076fce137090c341c9f2c1751b5aacf85eeb62b899bdda5936bb6fc08";
+      name = "kdeclarative-5.63.0.tar.xz";
     };
   };
   kded = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kded-5.62.0.tar.xz";
-      sha256 = "d2d7a979114ca770442cec0f89fe87730ff0c44b98ee64b39c2cada672fc03b1";
-      name = "kded-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kded-5.63.0.tar.xz";
+      sha256 = "055087306a3c7c970a13f8ba3fddaba433cc68fc67a5a88b56be9b179c33594e";
+      name = "kded-5.63.0.tar.xz";
     };
   };
   kdelibs4support = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/portingAids/kdelibs4support-5.62.0.tar.xz";
-      sha256 = "9cc10b4727b8ee3bae46af796e7da5d6ae620c543278814176a389ea178595ed";
-      name = "kdelibs4support-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/portingAids/kdelibs4support-5.63.0.tar.xz";
+      sha256 = "8cd614941fc201bac296a0e8ab010f73791ffb5cd72bce6f6cdf87fb2ae3be9e";
+      name = "kdelibs4support-5.63.0.tar.xz";
     };
   };
   kdesignerplugin = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/portingAids/kdesignerplugin-5.62.0.tar.xz";
-      sha256 = "b5c0769d0b1df99f456c3c6f22a48e8bdf9c15f00be2e0795ae5bc5170596e47";
-      name = "kdesignerplugin-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/portingAids/kdesignerplugin-5.63.0.tar.xz";
+      sha256 = "c9f63d672cbc04465e77eff07d62530e8f9a9129e0d6dfa7e13e0ad4bea6eff0";
+      name = "kdesignerplugin-5.63.0.tar.xz";
     };
   };
   kdesu = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kdesu-5.62.0.tar.xz";
-      sha256 = "9c22ad0a5c1d948a91846a34066155f64758b69ab005eb423bb02ba06301c80e";
-      name = "kdesu-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kdesu-5.63.0.tar.xz";
+      sha256 = "bd5f8f7a8d9e097e95d5189d32601e231931f9794ea3f34605c56b7b9b06150d";
+      name = "kdesu-5.63.0.tar.xz";
     };
   };
   kdewebkit = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/portingAids/kdewebkit-5.62.0.tar.xz";
-      sha256 = "5e45a7866b28d69e6d28f821011c020e53cc6e5b59bcdb7a5d9cb7bda37175e4";
-      name = "kdewebkit-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/portingAids/kdewebkit-5.63.0.tar.xz";
+      sha256 = "db78cf8b167562a211c20a081e23540d0613d2e6feec67d461bb9fc982ad6be8";
+      name = "kdewebkit-5.63.0.tar.xz";
     };
   };
   kdnssd = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kdnssd-5.62.0.tar.xz";
-      sha256 = "21554c6faf2f7136fb8f7a2908340c120ed0d5dc1475f5aeb8cafed1e4228009";
-      name = "kdnssd-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kdnssd-5.63.0.tar.xz";
+      sha256 = "f58d8260b5cdbef3eb777990d53666ab1df5be3f978e880ed1d6d810a361c9ae";
+      name = "kdnssd-5.63.0.tar.xz";
     };
   };
   kdoctools = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kdoctools-5.62.0.tar.xz";
-      sha256 = "471ce5106f80af7272d2ea54265bde5a833c8de7716e8bd82f7a5742939c3f48";
-      name = "kdoctools-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kdoctools-5.63.0.tar.xz";
+      sha256 = "a46a10424d6cd4dcb3d8a59b9fbd1bf9fe4f409af42decf853298b18bf4ecafe";
+      name = "kdoctools-5.63.0.tar.xz";
     };
   };
   kemoticons = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kemoticons-5.62.0.tar.xz";
-      sha256 = "fab145b2c4106be8a4f0024cb436d02d0fdcbf8666e9a790cc1cd98db1e70313";
-      name = "kemoticons-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kemoticons-5.63.0.tar.xz";
+      sha256 = "4d9b0608e9badcce1376032d75c650265108f2b4a38b65f0db9f513ccba72152";
+      name = "kemoticons-5.63.0.tar.xz";
     };
   };
   kfilemetadata = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kfilemetadata-5.62.0.tar.xz";
-      sha256 = "2d8488500b19a7d8f90712775e0353e16957857a89162d6c7b947dd5536245b0";
-      name = "kfilemetadata-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kfilemetadata-5.63.0.tar.xz";
+      sha256 = "a000dbfa729306c07e631c1ec2bd306c572ac605aa0f1b7389be617b566b9b87";
+      name = "kfilemetadata-5.63.0.tar.xz";
     };
   };
   kglobalaccel = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kglobalaccel-5.62.0.tar.xz";
-      sha256 = "b087ec1a23a50787d27e8c5d618d4097375a2f7b6188bc9077a5e60d11e2c04d";
-      name = "kglobalaccel-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kglobalaccel-5.63.0.tar.xz";
+      sha256 = "e670675025657acecd6795c584a6adbfbf64c83ac30a10db983520992ddfeef6";
+      name = "kglobalaccel-5.63.0.tar.xz";
     };
   };
   kguiaddons = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kguiaddons-5.62.0.tar.xz";
-      sha256 = "5fc61818ed054901a8b1a6a56a83ccaf5f38d9ea7c5761fa6279cd7316d81e44";
-      name = "kguiaddons-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kguiaddons-5.63.0.tar.xz";
+      sha256 = "b91ad511bbdacc60c1a41104011492d71a5116483dcccf1390c075fcb29a424c";
+      name = "kguiaddons-5.63.0.tar.xz";
     };
   };
   kholidays = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kholidays-5.62.0.tar.xz";
-      sha256 = "f9f7cc399b35cef9348b8fbaabb87145b689165a66b874e3250456f6bbdcb329";
-      name = "kholidays-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kholidays-5.63.0.tar.xz";
+      sha256 = "c728d03732c8570ec50359daf6166924847c9a0d17456d2fb91c1265019c6580";
+      name = "kholidays-5.63.0.tar.xz";
     };
   };
   khtml = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/portingAids/khtml-5.62.0.tar.xz";
-      sha256 = "35e3f7e419041f0892ea42c6506b627661137602c25f0f1d6a81537b583682c1";
-      name = "khtml-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/portingAids/khtml-5.63.0.tar.xz";
+      sha256 = "8d7ba064ffd5391e9b7a2b9d9784f815f2f1f1519cf6ddb7887bcede4c3ec795";
+      name = "khtml-5.63.0.tar.xz";
     };
   };
   ki18n = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/ki18n-5.62.0.tar.xz";
-      sha256 = "b11a0c94c7149798f3f6592e2c386a682d9c528d1e10a59ed3934a93acbc79cb";
-      name = "ki18n-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/ki18n-5.63.0.tar.xz";
+      sha256 = "491395d2d725e1f25acefeea542d1e12e51673636bbc657d5f1f2fbcdb02b7b9";
+      name = "ki18n-5.63.0.tar.xz";
     };
   };
   kiconthemes = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kiconthemes-5.62.0.tar.xz";
-      sha256 = "33fb5caf28ee763edeb3def66386a27f6a7b2bac6a6a0f0728dd4b222d11ebfe";
-      name = "kiconthemes-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kiconthemes-5.63.0.tar.xz";
+      sha256 = "dce004b5a210b7a96e78533909cb91ed2168534ae6303499f0777ac8c8b5e4a2";
+      name = "kiconthemes-5.63.0.tar.xz";
     };
   };
   kidletime = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kidletime-5.62.0.tar.xz";
-      sha256 = "dd2b6a9f7815c8e84b635e694cbf9ee207996d2cf3adb5a85eadd4a8de37f276";
-      name = "kidletime-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kidletime-5.63.0.tar.xz";
+      sha256 = "196cb99c7f30ea571f9a7e8c0b507ef95aa54731457f4bc9e4380ff1350da57d";
+      name = "kidletime-5.63.0.tar.xz";
     };
   };
   kimageformats = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kimageformats-5.62.0.tar.xz";
-      sha256 = "65c179e15dd9c81a4515eb9189951641cca4aad9e7456067a208658ce205c2c2";
-      name = "kimageformats-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kimageformats-5.63.0.tar.xz";
+      sha256 = "4be4247672c21538afecc2f784cee8d0e963a31a7a8c855d5d7acbe3571ac397";
+      name = "kimageformats-5.63.0.tar.xz";
     };
   };
   kinit = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kinit-5.62.0.tar.xz";
-      sha256 = "5c4b066362ab6528b5c9ac654c20cc4eeed87e5384b26b3aa1df968c98c1e21a";
-      name = "kinit-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kinit-5.63.0.tar.xz";
+      sha256 = "9dcb8d59419066a11b11b64dc028f8cccf7713cd5230451ca8ea5b724c8ae01a";
+      name = "kinit-5.63.0.tar.xz";
     };
   };
   kio = {
-    version = "5.62.1";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kio-5.62.1.tar.xz";
-      sha256 = "4b149085bcfbcd729d808a34bcbd4b11f5f9526aa919c82eaddabc1e88113df0";
-      name = "kio-5.62.1.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kio-5.63.0.tar.xz";
+      sha256 = "9478aa457b6059cba00a2263fefe01a678c3272012e5cb94fed6c486a4c10f11";
+      name = "kio-5.63.0.tar.xz";
     };
   };
   kirigami2 = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kirigami2-5.62.0.tar.xz";
-      sha256 = "b3cc36bddb5e52617075961b2cbaecbb94492523bcc6801a3ad29a35c43bd912";
-      name = "kirigami2-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kirigami2-5.63.0.tar.xz";
+      sha256 = "db03144ea410bf9c400589f05b52e51c06ddd5cfc613cc639f33c5fa7a68e6ec";
+      name = "kirigami2-5.63.0.tar.xz";
     };
   };
   kitemmodels = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kitemmodels-5.62.0.tar.xz";
-      sha256 = "4ed6c4081cf6493d6f40ab45deb61325346ab8577eadec7ba8af6a36d7a6485e";
-      name = "kitemmodels-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kitemmodels-5.63.0.tar.xz";
+      sha256 = "2d978b4403c2b88f3b1c2795260c4a491d2c6278cf0ac02814afbdb41a787081";
+      name = "kitemmodels-5.63.0.tar.xz";
     };
   };
   kitemviews = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kitemviews-5.62.0.tar.xz";
-      sha256 = "34881a269bdae7e3643ab73290931859437fde72042a066170e7467422408065";
-      name = "kitemviews-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kitemviews-5.63.0.tar.xz";
+      sha256 = "dfe37a7baf4069d18834485e2b5ce0a5fb3b22194bbe4d7e9f24c9c74de00096";
+      name = "kitemviews-5.63.0.tar.xz";
     };
   };
   kjobwidgets = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kjobwidgets-5.62.0.tar.xz";
-      sha256 = "e3607167361fdd6874a165881de523505bd00d8fabb755abf62114c017a39c93";
-      name = "kjobwidgets-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kjobwidgets-5.63.0.tar.xz";
+      sha256 = "f68e9cfd949a2c981e048fdde2905419853bb40f7a00bb43f6c9d45b5529e05d";
+      name = "kjobwidgets-5.63.0.tar.xz";
     };
   };
   kjs = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/portingAids/kjs-5.62.0.tar.xz";
-      sha256 = "aaff97d97e3163f890001b7d2e4c0329fdd9d9c53ce4924233246f3ef6cd5962";
-      name = "kjs-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/portingAids/kjs-5.63.0.tar.xz";
+      sha256 = "37ab39659cec1ea141d244b3c59678f19d1609299e0c084e2d6a4dc49255fa9b";
+      name = "kjs-5.63.0.tar.xz";
     };
   };
   kjsembed = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/portingAids/kjsembed-5.62.0.tar.xz";
-      sha256 = "3763c5f67fa92803b5003a41c5b696524be3d0528018a3d5643abc25b161c23b";
-      name = "kjsembed-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/portingAids/kjsembed-5.63.0.tar.xz";
+      sha256 = "eb444305618f04c0e804ea661956e217f57549b71c6fae94f1222a1b36355903";
+      name = "kjsembed-5.63.0.tar.xz";
     };
   };
   kmediaplayer = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/portingAids/kmediaplayer-5.62.0.tar.xz";
-      sha256 = "2d7fa77c085ab0a48e3ce41ec5d6ffa16fbf7194f2d6ace43e37967c0ffb7880";
-      name = "kmediaplayer-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/portingAids/kmediaplayer-5.63.0.tar.xz";
+      sha256 = "b54d4184ff04e5c02dec06259dd6002fa4a9d2b32d3325b3cf43fb49071c65a7";
+      name = "kmediaplayer-5.63.0.tar.xz";
     };
   };
   knewstuff = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/knewstuff-5.62.0.tar.xz";
-      sha256 = "5ec7806bf1c5d24a0f393fc48950afefc4bbd1b04b2ad1db59f5f05ecd8f0195";
-      name = "knewstuff-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/knewstuff-5.63.0.tar.xz";
+      sha256 = "5b63a5f5ca144536ffd8748855947fce120af0a3dc490debf53db579153e755e";
+      name = "knewstuff-5.63.0.tar.xz";
     };
   };
   knotifications = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/knotifications-5.62.0.tar.xz";
-      sha256 = "55ec35bc9ddccd12289d9501b11d453885eabb9caebd4b93199d7c662a147263";
-      name = "knotifications-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/knotifications-5.63.0.tar.xz";
+      sha256 = "886aa99e21deaf35ba626f38d60fcb4f6ce831b1e03dcade79d6e0098a7576e6";
+      name = "knotifications-5.63.0.tar.xz";
     };
   };
   knotifyconfig = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/knotifyconfig-5.62.0.tar.xz";
-      sha256 = "bb51d1a3f69f9faf274ee381d6d267bf4a69edbbdfcfd9efcab76270db4f8e4d";
-      name = "knotifyconfig-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/knotifyconfig-5.63.0.tar.xz";
+      sha256 = "24ffc43ec414f6dee675f630c275317c74ce5ba60ece159c69780edfad7e20b5";
+      name = "knotifyconfig-5.63.0.tar.xz";
     };
   };
   kpackage = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kpackage-5.62.0.tar.xz";
-      sha256 = "588e6f7b0c066993dbd9b6a0fd2535cd2f1c58ea5bd7ebe1dc381049776bbf62";
-      name = "kpackage-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kpackage-5.63.0.tar.xz";
+      sha256 = "050b7f942ef0ce8ea99c1bddb119ee41905a70c2a5d52a9af63a4ea9599ca7c0";
+      name = "kpackage-5.63.0.tar.xz";
     };
   };
   kparts = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kparts-5.62.0.tar.xz";
-      sha256 = "2249e70de0b57f13d8ee7a2840106b5a4aed05a6b73da9245101e0cbc9c846ef";
-      name = "kparts-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kparts-5.63.0.tar.xz";
+      sha256 = "dc269356119c396ceea7a8fc3932209cec13eabb43974b4016b555921319a055";
+      name = "kparts-5.63.0.tar.xz";
     };
   };
   kpeople = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kpeople-5.62.0.tar.xz";
-      sha256 = "e061991f08e6642e61531a630a81927ea0ccd7402f469806a6cfeecf9b5064a2";
-      name = "kpeople-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kpeople-5.63.0.tar.xz";
+      sha256 = "d43d6229a4963ff631d5b0b690bc1230d55e7bcb1abc03d245c33488a28050e0";
+      name = "kpeople-5.63.0.tar.xz";
     };
   };
   kplotting = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kplotting-5.62.0.tar.xz";
-      sha256 = "7472943518a4b0e2fe1877ce47b9f667e178822926985a0efc9c20361097b94e";
-      name = "kplotting-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kplotting-5.63.0.tar.xz";
+      sha256 = "2957b8c5262e717950771a4f7bace00ff115069bb0db22b77e819d21c9c07786";
+      name = "kplotting-5.63.0.tar.xz";
     };
   };
   kpty = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kpty-5.62.0.tar.xz";
-      sha256 = "6efd3a3103f15ee825b220ac309bcce3bbce56e9b915e61a4277a2cb096bcb96";
-      name = "kpty-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kpty-5.63.0.tar.xz";
+      sha256 = "79d2a9969cf2c20b41b701145f223151f618b50d4cf1466c2038b46902086683";
+      name = "kpty-5.63.0.tar.xz";
     };
   };
   kross = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/portingAids/kross-5.62.0.tar.xz";
-      sha256 = "38bf9a57f181d823974a00896d89ae7106488c2ccbd7179e295d297edb338563";
-      name = "kross-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/portingAids/kross-5.63.0.tar.xz";
+      sha256 = "ecc1f2ac39b4d9d53e52b30aca40cfc1d5b7cfc834a321f1e3dbd4d5e7bb515d";
+      name = "kross-5.63.0.tar.xz";
     };
   };
   krunner = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/krunner-5.62.0.tar.xz";
-      sha256 = "21b9564d07395f0e1c5c09557ffc64eb1929dd8925914fdb581f5daa537b01fc";
-      name = "krunner-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/krunner-5.63.0.tar.xz";
+      sha256 = "aa58b6301de114e7f0a420982f1387dfadac2112aac1339182af18f4f4e7583e";
+      name = "krunner-5.63.0.tar.xz";
     };
   };
   kservice = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kservice-5.62.0.tar.xz";
-      sha256 = "a2e105ae8202fa0d9f443490c56e25083c0b9ee285aa82fa26bb8a14f9999db8";
-      name = "kservice-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kservice-5.63.0.tar.xz";
+      sha256 = "93ff8eef9bafccec78fe972aefd8d839086c9e3e13a8affc35d8e5c813bfaae5";
+      name = "kservice-5.63.0.tar.xz";
     };
   };
   ktexteditor = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/ktexteditor-5.62.0.tar.xz";
-      sha256 = "e02d54035367071d44a1499a7f6c482491116c5676fa8ceb57b1e9f564975092";
-      name = "ktexteditor-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/ktexteditor-5.63.0.tar.xz";
+      sha256 = "0abbefbad6d66da767b99621f1dc2c4e1568012bff809fc4469608337236d46d";
+      name = "ktexteditor-5.63.0.tar.xz";
     };
   };
   ktextwidgets = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/ktextwidgets-5.62.0.tar.xz";
-      sha256 = "ec34931658cbe3a7ad7419a6e588cd9f9981e9b5ab2400e8b6f2b79b29f83774";
-      name = "ktextwidgets-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/ktextwidgets-5.63.0.tar.xz";
+      sha256 = "0a62b21fc2fc94984d89da81372551b380a2c71293df3f3def29bc559aaa61e1";
+      name = "ktextwidgets-5.63.0.tar.xz";
     };
   };
   kunitconversion = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kunitconversion-5.62.0.tar.xz";
-      sha256 = "e96ce3efcb6efe3afc0d5cf093971ea89fe2f20660da16349309cf6748446f41";
-      name = "kunitconversion-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kunitconversion-5.63.0.tar.xz";
+      sha256 = "ffe759050f0ac56d26049906b7beb5be8bc16d15917a16d287962725bb14f87b";
+      name = "kunitconversion-5.63.0.tar.xz";
     };
   };
   kwallet = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kwallet-5.62.0.tar.xz";
-      sha256 = "911d1f3320e7e3d25243e134ba0e42cd5e3ed2ee6c846dbb13777b1a4b338a5b";
-      name = "kwallet-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kwallet-5.63.0.tar.xz";
+      sha256 = "0f094d52f1a14f04006dcbec4c8bcd7972a6e6b6fb62c6c9c5dc40405faee3b6";
+      name = "kwallet-5.63.0.tar.xz";
     };
   };
   kwayland = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kwayland-5.62.0.tar.xz";
-      sha256 = "c9f513008c91e70b09f5acb76dde332491afde0e94948066c2f1e621bc368eb6";
-      name = "kwayland-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kwayland-5.63.0.tar.xz";
+      sha256 = "afcd39152c364a44c85c78e56bcaa5bb70c0a221ecfae3811b14e60a7884e80f";
+      name = "kwayland-5.63.0.tar.xz";
     };
   };
   kwidgetsaddons = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kwidgetsaddons-5.62.0.tar.xz";
-      sha256 = "3a8e75d544783a1f567016f2669c3cfdbf2809b0a3d25afd03d38af62a493671";
-      name = "kwidgetsaddons-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kwidgetsaddons-5.63.0.tar.xz";
+      sha256 = "cce332723324bf3991dc6e6ad8994ff96aae243631f7b4449505fb39f6d8efdb";
+      name = "kwidgetsaddons-5.63.0.tar.xz";
     };
   };
   kwindowsystem = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kwindowsystem-5.62.0.tar.xz";
-      sha256 = "116d75216ea001b2fc8688a72bcc6105b0b0966a2c5a084497f3aef80d158a67";
-      name = "kwindowsystem-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kwindowsystem-5.63.0.tar.xz";
+      sha256 = "e8e7eebe02d17c9cc17a2b4e44f8ed78c4fca782bf5991900e77ad3c2f5a7359";
+      name = "kwindowsystem-5.63.0.tar.xz";
     };
   };
   kxmlgui = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kxmlgui-5.62.0.tar.xz";
-      sha256 = "bc4321b4d44b0af1c2808814b89231a8c9e86de22ca1c0b080a769819ebc5d50";
-      name = "kxmlgui-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kxmlgui-5.63.0.tar.xz";
+      sha256 = "f1a0b8e72da813251f22b675e5f1596d2675c41eb02a8aa8ea8423faae721574";
+      name = "kxmlgui-5.63.0.tar.xz";
     };
   };
   kxmlrpcclient = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/kxmlrpcclient-5.62.0.tar.xz";
-      sha256 = "c284c3e5962d2ed6d0737e5814b85fa4d7926131b7799272cb56c464a12c4530";
-      name = "kxmlrpcclient-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/kxmlrpcclient-5.63.0.tar.xz";
+      sha256 = "2c215687514d0c2f71f4fcf25d9a104e1ab6822eeb03fd8e9f17df28bb67024d";
+      name = "kxmlrpcclient-5.63.0.tar.xz";
     };
   };
   modemmanager-qt = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/modemmanager-qt-5.62.0.tar.xz";
-      sha256 = "b2a6517377b53aca895efd657d553dc5b057a673c07ccb10786031240b11adf5";
-      name = "modemmanager-qt-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/modemmanager-qt-5.63.0.tar.xz";
+      sha256 = "4d0153d89be703662c11839adc5f4883df32ecc9b4781b0a20c07bcfc2c1657b";
+      name = "modemmanager-qt-5.63.0.tar.xz";
     };
   };
   networkmanager-qt = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/networkmanager-qt-5.62.0.tar.xz";
-      sha256 = "08f73ced96866b9dfded574a87c9e887dc907fc510d2764a4aa09315511cedf9";
-      name = "networkmanager-qt-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/networkmanager-qt-5.63.0.tar.xz";
+      sha256 = "2fd194fa64838dbf419df0a907bac5b1105f29f2261c96de4330283fa3f9ae79";
+      name = "networkmanager-qt-5.63.0.tar.xz";
     };
   };
   oxygen-icons5 = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/oxygen-icons5-5.62.0.tar.xz";
-      sha256 = "c066bc96fd45f3553e3c344c7cef34afda3180c95bf67af6cf20e964fd5c1a00";
-      name = "oxygen-icons5-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/oxygen-icons5-5.63.0.tar.xz";
+      sha256 = "2fe1d14add182c5537596bc19f1cafb4a1e25052cb4391d8f8d7ea18b55f0966";
+      name = "oxygen-icons5-5.63.0.tar.xz";
     };
   };
   plasma-framework = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/plasma-framework-5.62.0.tar.xz";
-      sha256 = "324bf14078459954c355bb6f146b927f6cbf915109365cdc58c1d81c8495bdb4";
-      name = "plasma-framework-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/plasma-framework-5.63.0.tar.xz";
+      sha256 = "914194ca699d4772dc3f3767ef1a536d87e8d31d325ad052e9745270388e1f5c";
+      name = "plasma-framework-5.63.0.tar.xz";
     };
   };
   prison = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/prison-5.62.0.tar.xz";
-      sha256 = "d7a024881119e2e91fe2ef98ec982f33e87d3f5584c3e4438638e23cf0106fb0";
-      name = "prison-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/prison-5.63.0.tar.xz";
+      sha256 = "85ffbf88aa02bbecadd88572f035c72c932d3329a0aedcc91994572c64a9f36a";
+      name = "prison-5.63.0.tar.xz";
     };
   };
   purpose = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/purpose-5.62.0.tar.xz";
-      sha256 = "ed0bdc72b1b95fe988fb2ceba5cc1bd36b5bf00d30c098e9de50fdc36d3b3492";
-      name = "purpose-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/purpose-5.63.0.tar.xz";
+      sha256 = "0e59f96272a81340914345599f231af839a23d311f770a2536aaa51f46f885d5";
+      name = "purpose-5.63.0.tar.xz";
     };
   };
   qqc2-desktop-style = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/qqc2-desktop-style-5.62.0.tar.xz";
-      sha256 = "97234e956a7fc09bef0665e9a759d6f370419bd3cd2bbbd700849e4cbe549bfa";
-      name = "qqc2-desktop-style-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/qqc2-desktop-style-5.63.0.tar.xz";
+      sha256 = "859a2cdc4e5e357e0d8024b68170fcb30a5e9df0e0ecb2fc2dc614ebca38e2eb";
+      name = "qqc2-desktop-style-5.63.0.tar.xz";
     };
   };
   solid = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/solid-5.62.0.tar.xz";
-      sha256 = "24a01a7e89b2c1e39cb9ebc477f80f5ab966d35fce00f63682b159a15de64cc3";
-      name = "solid-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/solid-5.63.0.tar.xz";
+      sha256 = "d4729dca2d6775e897612f8d0f0c5c23335f86aad84270a5b20e8606fd242244";
+      name = "solid-5.63.0.tar.xz";
     };
   };
   sonnet = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/sonnet-5.62.0.tar.xz";
-      sha256 = "a1a2d3500d7fc51d94fd6f9d951c83be86436284aeda8416963fc5213956a69a";
-      name = "sonnet-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/sonnet-5.63.0.tar.xz";
+      sha256 = "2f26251d7008de895dd5962a7ba09fbb82beaabbe88b8e5cd259585ebbaf1d3f";
+      name = "sonnet-5.63.0.tar.xz";
     };
   };
   syndication = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/syndication-5.62.0.tar.xz";
-      sha256 = "d315a5a5e691925df44ce30abbd5208b764a72eb42d38dc5b5ca134d71c05462";
-      name = "syndication-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/syndication-5.63.0.tar.xz";
+      sha256 = "e609c7f36559d6081d4ffe5c3cf995d96c620f18550f14f274d4c717423713b4";
+      name = "syndication-5.63.0.tar.xz";
     };
   };
   syntax-highlighting = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/syntax-highlighting-5.62.0.tar.xz";
-      sha256 = "897fac9ec2e5112d629da464d47223129e547c314369e1518a12c5c94ff2a6fd";
-      name = "syntax-highlighting-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/syntax-highlighting-5.63.0.tar.xz";
+      sha256 = "9a29d8311ab41d74edcea71795658193f5221517870ff5e8ee4b07cc38a9c023";
+      name = "syntax-highlighting-5.63.0.tar.xz";
     };
   };
   threadweaver = {
-    version = "5.62.0";
+    version = "5.63.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.62/threadweaver-5.62.0.tar.xz";
-      sha256 = "aa1704c20c6d38fde4f9988e13cb97356e1c69c7a9d0401870b1515a2814294a";
-      name = "threadweaver-5.62.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.63/threadweaver-5.63.0.tar.xz";
+      sha256 = "4fb56509b42cf02750c063531c981d5a663210e628dd280b7a6c5755ad01497c";
+      name = "threadweaver-5.63.0.tar.xz";
     };
   };
 }
