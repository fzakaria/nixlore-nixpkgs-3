From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windsend: 1.7.5 -> 1.8.0
Date: Sun, 20 Dec 2026 07:55:04 +0000
Message-ID: <604969.patch.89562bbb3618@nixpkgs.nixlore.dev>
In-Reply-To: <604969@nixpkgs.nixlore.dev>
References: <604969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604969/commits/89562bbb361874041fc283ea0a595def6bc14e88
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windsend/package.nix          |   8 +-
 pkgs/by-name/wi/windsend/pubspec.lock.json    | 350 ++++++++++--------
 .../sqlite3/default.nix                       |   2 +
 .../super_native_extensions/build.dart        |  19 +
 .../super_native_extensions/default.nix       |  21 +-
 5 files changed, 248 insertions(+), 152 deletions(-)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/super_native_extensions/build.dart

diff --git a/pkgs/by-name/wi/windsend/package.nix b/pkgs/by-name/wi/windsend/package.nix
index 3c8b34880481..7fe0f03fb956 100644
--- a/pkgs/by-name/wi/windsend/package.nix
+++ b/pkgs/by-name/wi/windsend/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  flutter344,
+  flutter350,
   fetchFromGitHub,
   cmake,
   copyDesktopItems,
@@ -16,15 +16,15 @@
   wayland-scanner,
 }:
 
-flutter344.buildFlutterApplication (finalAttrs: {
+flutter350.buildFlutterApplication (finalAttrs: {
   pname = "windsend";
-  version = "1.7.5";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "doraemonkeys";
     repo = "WindSend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-we/msDVdxf9V8H14R4Sa5HX0/dALutLN8TIRhbDRLsw=";
+    hash = "sha256-au2PfoOPUh9iFf8h12fWVUzLBWCADaUvDFn/OM2Dd1I=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/wi/windsend/pubspec.lock.json b/pkgs/by-name/wi/windsend/pubspec.lock.json
index 10aa33787441..49a521898ae7 100644
--- a/pkgs/by-name/wi/windsend/pubspec.lock.json
+++ b/pkgs/by-name/wi/windsend/pubspec.lock.json
@@ -4,11 +4,11 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "a49d6cf99e8d8e7a8e93668d09ced0bbdb954d0b4fccc2f5f9241c6b87fad95c",
+        "sha256": "382eb47d696a0c17fe583f2542aa5492e0d52573c817d9e3ad626a02844e5a4e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "99.0.0"
+      "version": "112.0.0"
     },
     "accessing_security_scoped_resource": {
       "dependency": "transitive",
@@ -24,21 +24,21 @@
       "dependency": "transitive",
       "description": {
         "name": "analyzer",
-        "sha256": "663efa951fb8a45e06f491223a604c93820598f20e6a99c25617a1576065e8b7",
+        "sha256": "6efeb296e805e7e4b67d1685193ffb6a34eb39486b16bdfc8e38b31e59ccb946",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "12.1.0"
+      "version": "14.8.0"
     },
     "android_file_picker": {
       "dependency": "transitive",
       "description": {
         "name": "android_file_picker",
-        "sha256": "b8462091dcdd075511a842272374be2232e917ee2a51ecdba4aca02bff529482",
+        "sha256": "f7f2815a7da15596137b59ab398475d03d3f85f498b505432dce09fce0a942da",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.1"
+      "version": "2.4.1"
     },
     "archive": {
       "dependency": "transitive",
@@ -94,21 +94,21 @@
       "dependency": "transitive",
       "description": {
         "name": "build",
-        "sha256": "45d14a0fb23e018d8287c32fc98d726ce466b231928ed9b9200f29bd3ccd39ae",
+        "sha256": "50df3d1558953a0d936401c1687cc41dbc039f9132f538c7bcb2aac2a580ae7f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.7"
+      "version": "5.0.0"
     },
     "build_config": {
       "dependency": "transitive",
       "description": {
         "name": "build_config",
-        "sha256": "d466ed2dc9c6cd1d169948879b84ee061eb5e22c64a7c6089879c6296d272a8d",
+        "sha256": "4703a785fbc3c266c5c7518589d0863f6a05078ee33f7ca5aa4b87a56f1cedd2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.3"
+      "version": "1.4.0"
     },
     "build_daemon": {
       "dependency": "transitive",
@@ -124,31 +124,31 @@
       "dependency": "direct dev",
       "description": {
         "name": "build_runner",
-        "sha256": "5367e521935b102bdf1e735d2aab461e36b2edca6517662d088dd04cc39f8d16",
+        "sha256": "0a1f99cc630ab049f469369eec077635b28bab29e8d053bde61c8ad0c9b67d65",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.15.1"
+      "version": "2.17.2"
     },
     "built_collection": {
       "dependency": "transitive",
       "description": {
         "name": "built_collection",
-        "sha256": "44922ecebd8e3d0cef743dadd3b54df4e87e2a4c52a29465a1872aa9e192caa8",
+        "sha256": "68c430bce63c47a00d7c978545777d2f6315bb1dbbb098d4f60cfd3148b8bc61",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.2"
+      "version": "6.0.0"
     },
     "built_value": {
       "dependency": "transitive",
       "description": {
         "name": "built_value",
-        "sha256": "f87ea98192116f7093cb214551ce1929caae0681fdba282b3d8b4462adee7bb7",
+        "sha256": "c909bcf7b192256e8dc710efb11df369fdf069aa4f0615f49371d00eb0d7679f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.13.0"
+      "version": "8.13.1"
     },
     "characters": {
       "dependency": "transitive",
@@ -194,11 +194,11 @@
       "dependency": "transitive",
       "description": {
         "name": "cli_util",
-        "sha256": "ff6785f7e9e3c38ac98b2fb035701789de90154024a75b6cb926445e83197d1c",
+        "sha256": "d074d976edc0137e8730a064b22c8e5ea25c7ef7dde32bd94ab736934fb815f5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.4.2"
+      "version": "0.6.2"
     },
     "clipshare_clipboard_listener": {
       "dependency": "direct main",
@@ -214,21 +214,21 @@
       "dependency": "transitive",
       "description": {
         "name": "clock",
-        "sha256": "fddb70d9b5277016c77a80201021d40a2247104d9f4aa7bab7157b7e3f05b84b",
+        "sha256": "e51d50bca3217c9a9fa2b41a30e4a38971133f5f9ec7a3d57bae095007f1d28e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.2"
+      "version": "1.1.3"
     },
     "code_assets": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
         "name": "code_assets",
-        "sha256": "bf394f466ba9205f1812a0433b392d6af280f155f56651eda7c18cc32ed493b8",
+        "sha256": "1ef22a0be3af9370bd9481ac76db114db92bfe75d5ca2b2d7bc911764478a4d9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.1"
+      "version": "2.2.0"
     },
     "collection": {
       "dependency": "direct main",
@@ -264,11 +264,11 @@
       "dependency": "transitive",
       "description": {
         "name": "coverage",
-        "sha256": "956a3de0725ca232ad353565a8290d3357592bf4250f6f298a185e2d949c5d3d",
+        "sha256": "8877574b53777c6627f436538eaf4a0485eebb49e19a3cace38474af60584613",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.15.1"
+      "version": "1.16.2"
     },
     "cross_file": {
       "dependency": "transitive",
@@ -324,21 +324,21 @@
       "dependency": "direct main",
       "description": {
         "name": "custom_refresh_indicator",
-        "sha256": "4b570ec0b526631b49de22c861a129e04572bbd76c24f0772dbd703a0822b4f3",
+        "sha256": "15393720b5b13946921fadc9f3cdecdd204ff60985b1a037e8da4035d3560f7b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.2"
+      "version": "4.1.0"
     },
     "dart_style": {
       "dependency": "transitive",
       "description": {
         "name": "dart_style",
-        "sha256": "a4c1ccfee44c7e75ed80484071a5c142a385345e658fd8bd7c4b5c97e7198f98",
+        "sha256": "a0e4f65339b31eb6a9e6a12e14b4682a48d46fbc54a82f4a702396fbdbac63a7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.8"
+      "version": "3.1.14"
     },
     "dbus": {
       "dependency": "transitive",
@@ -404,21 +404,21 @@
       "dependency": "direct main",
       "description": {
         "name": "drift",
-        "sha256": "bab55d542d63765f6250ee3e2c62e11bfa1145d4ec2ffa05353c8fb4e10b52c1",
+        "sha256": "3b39fd2295fde089c0f7d7d5798ff53b75eea8155c808d9b37a345a1c0123f8d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.34.4"
+      "version": "2.36.0"
     },
     "drift_dev": {
       "dependency": "direct dev",
       "description": {
         "name": "drift_dev",
-        "sha256": "9cfff1576b49725da0d32c040651a41ae195e8c4af8d8da301593e41d7abc2f7",
+        "sha256": "ebf92abb3b5eea78f9d39c7bcb69f824d70368173ec437f9b7dea69ac8a786ff",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.34.0"
+      "version": "2.36.0"
     },
     "fake_async": {
       "dependency": "transitive",
@@ -474,51 +474,51 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "5b99250437a4d34ee2cdc0686924452103540eaa1c248094b63f07f9d7216f6c",
+        "sha256": "97854995ab7735490bb57036332a65f035810141d370676ddec816fd361b2e38",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "13.4.1"
+      "version": "13.6.3"
     },
     "file_picker_darwin": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_darwin",
-        "sha256": "34e3344225bccfa1d45a8af025da58702f13efecad67b763dc0eb2691f388afb",
+        "sha256": "aaba39cfab1d393faeb2ab1dd7acbf5e7e0ec72d5dda536fced126a3a34a4e18",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.2"
+      "version": "2.7.1"
     },
     "file_picker_linux": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_linux",
-        "sha256": "cf3889644e8e54551f5c3a4f98b6b6ef5f0ef85c07d2a0c1a969538983be2f9b",
+        "sha256": "bb50ad23ba926b90b572705a7d13e1db4d84261e841d09d72218a749b292b678",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.5"
+      "version": "2.1.0"
     },
     "file_picker_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_platform_interface",
-        "sha256": "a2ef71c4628f92a4471d424576e3bf7042b40a2683c9f9a0e3033a7fc7f7763c",
+        "sha256": "9d94eb4c82bb1cc49a986fe8c463f320c65b429c0b47caa1d3e857645babb8d4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.3.0"
+      "version": "4.5.0"
     },
     "file_picker_web": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_web",
-        "sha256": "97f7085e3c4f5724595bbd94e8f380f7a690e9066140a5fb711e97ac45a02008",
+        "sha256": "8a1ed3d12401f10ec42a91a568b30207e7937a5a116956b83ba9301344c6da59",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.2.2"
+      "version": "4.4.0"
     },
     "file_selector": {
       "dependency": "direct main",
@@ -544,11 +544,11 @@
       "dependency": "transitive",
       "description": {
         "name": "file_selector_ios",
-        "sha256": "97269e5307a0ab813b1fa2430bada0a96e0afb74848417f8676f64ba5de0051c",
+        "sha256": "5b42ec0ef7626124b4624ea244341e9df780406793c204e89fa68a2e71af115c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.3+6"
+      "version": "0.5.3+7"
     },
     "file_selector_linux": {
       "dependency": "transitive",
@@ -564,11 +564,11 @@
       "dependency": "transitive",
       "description": {
         "name": "file_selector_macos",
-        "sha256": "d57c62362766b5e7ae739448650b66c6aab7a68ba7ecc65e04018652645ae0f4",
+        "sha256": "d785431f1910aac8a50e5c492cae912320158030a88703c67b9ef7f1f96fd7ba",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.5+1"
+      "version": "0.9.5+2"
     },
     "file_selector_platform_interface": {
       "dependency": "transitive",
@@ -728,11 +728,11 @@
       "dependency": "transitive",
       "description": {
         "name": "frontend_server_client",
-        "sha256": "404dbf9bce29beafbe9dcb19219447b6f7d49900cd42b8d3b7af102b24508e25",
+        "sha256": "2b56423afc7651a81da53ed3a4f9f51e92572293f54d0d54e19b759f13714849",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.0"
+      "version": "4.2.0"
     },
     "glob": {
       "dependency": "transitive",
@@ -758,21 +758,21 @@
       "dependency": "transitive",
       "description": {
         "name": "hooks",
-        "sha256": "9a62a50b50b769a737bc0a8ff381f333529df3ab746b2f6b02e83760231455ba",
+        "sha256": "eaac480a35ec0814146c2c48d96aaa829e0e44a7662c88ae84c9edf4bc35651f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.2"
+      "version": "2.2.0"
     },
     "http": {
       "dependency": "transitive",
       "description": {
         "name": "http",
-        "sha256": "87721a4a50b19c7f1d49001e51409bddc46303966ce89a65af4f4e6004896412",
+        "sha256": "79f17b885a65319586e991fd2a5adaf1cb5d42e2a5c284ed9eb214fb7fa0346c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.6.0"
+      "version": "1.7.0"
     },
     "http_multi_server": {
       "dependency": "transitive",
@@ -788,11 +788,11 @@
       "dependency": "transitive",
       "description": {
         "name": "http_parser",
-        "sha256": "178d74305e7866013777bab2c3d8726205dc5a4dd935297175b19a23a2e66571",
+        "sha256": "4cd9cbf928bc9317e66a752acb5a2bc04b35a69d3297526d6e754eca29b672be",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.2"
+      "version": "4.1.3"
     },
     "image": {
       "dependency": "direct main",
@@ -818,11 +818,11 @@
       "dependency": "direct main",
       "description": {
         "name": "intl",
-        "sha256": "3df61194eb431efc39c4ceba583b95633a403f46c9fd341e550ce0bfa50e9aa5",
+        "sha256": "1ca20c894b1717686a2319b8548763d812bc0aabdac580420a44c5178c57a867",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.20.2"
+      "version": "0.20.3"
     },
     "io": {
       "dependency": "transitive",
@@ -848,51 +848,51 @@
       "dependency": "transitive",
       "description": {
         "name": "irondash_engine_context",
-        "sha256": "2bb0bc13dfda9f5aaef8dde06ecc5feb1379f5bb387d59716d799554f3f305d7",
+        "sha256": "eccd423b2e6b821338fc3c0bf4d12192cff7a4a3f5c66c6abc704f25aa3886b1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.5"
+      "version": "0.6.0-dev.0"
     },
     "irondash_message_channel": {
       "dependency": "transitive",
       "description": {
         "name": "irondash_message_channel",
-        "sha256": "b4101669776509c76133b8917ab8cfc704d3ad92a8c450b92934dd8884a2f060",
+        "sha256": "247e07d6b8694d9fd2c372832a6c5ef057298aa9a52ed4d74861c064096ee1ab",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.0"
+      "version": "0.8.0-dev.0"
     },
     "jni": {
       "dependency": "transitive",
       "description": {
         "name": "jni",
-        "sha256": "19764f78f6b9e0d40f6395b04649d1046eb57f5ccf05afce50cc63e5a82777b0",
+        "sha256": "d8a582a3d24d7445b96497f9b0a02c6b12d58f3d8100135c35f5b0d4a6e8fdc6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.1"
+      "version": "1.3.0"
     },
     "jni_flutter": {
       "dependency": "transitive",
       "description": {
         "name": "jni_flutter",
-        "sha256": "586594ad345b403bda8a794b0b8a9e34298238b86c2a7d7f15160b092fe9ef3d",
+        "sha256": "fc3c47be79a79e184af17ae14359dd9d2d27cf87d17749f809f86d84cd3d8561",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.0"
+      "version": "1.1.1"
     },
     "jni_util": {
       "dependency": "transitive",
       "description": {
         "name": "jni_util",
-        "sha256": "1ba86da04a5f2bf18fde2edb235587e70c5b0fc5bd4ba955f46b00942c3fc35f",
+        "sha256": "ed3b9d3bad508b9fe91fcd7bfc8dc0d45c24173ecad2c48a035a2eec1f8b09e1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.0"
+      "version": "1.0.1"
     },
     "json_annotation": {
       "dependency": "transitive",
@@ -954,6 +954,16 @@
       "source": "hosted",
       "version": "6.1.0"
     },
+    "listen": {
+      "dependency": "transitive",
+      "description": {
+        "name": "listen",
+        "sha256": "47501a08016a43fcad79252439d723f50f14f88fa7bfd8a177e0a417e5c9e1f2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.1"
+    },
     "logger": {
       "dependency": "direct main",
       "description": {
@@ -988,11 +998,11 @@
       "dependency": "transitive",
       "description": {
         "name": "matcher",
-        "sha256": "dc0b7dc7651697ea4ff3e69ef44b0407ea32c487a39fff6a4004fa585e901861",
+        "sha256": "31bd099b47c10cd1aeb55146a2d46ce0277630ecef3f7dae54ad7873f36696cd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.12.19"
+      "version": "0.12.20"
     },
     "material_color_utilities": {
       "dependency": "transitive",
@@ -1019,11 +1029,11 @@
       "dependency": "transitive",
       "description": {
         "name": "meta",
-        "sha256": "1741988757a65eb6b36abe716829688cf01910bbf91c34354ff7ec1c3de2b349",
+        "sha256": "307249ce4ff29d58a18e97f6345f539382eb9c9c29ecda628900f31de0443dd9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.18.0"
+      "version": "1.19.0"
     },
     "mime": {
       "dependency": "transitive",
@@ -1036,14 +1046,24 @@
       "version": "2.1.0"
     },
     "native_toolchain_c": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
         "name": "native_toolchain_c",
-        "sha256": "f9c168717100ae6d9fee9ffb0be379bf1f8b26b0f6bcbd4fdddcd931993a6a72",
+        "sha256": "6c049c1ca4854a8dc0f118042eefef3e3eac572ad9e5f4047e44cf3dcb9191f0",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.19.7"
+    },
+    "native_toolchain_rust": {
+      "dependency": "direct overridden",
+      "description": {
+        "name": "native_toolchain_rust",
+        "sha256": "4ebc247bc86c687e7f1a3eaff359cba9d9f9e6fcb9305da04c0c51dd2c751064",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.19.2"
+      "version": "1.1.2"
     },
     "network_info_plus": {
       "dependency": "direct main",
@@ -1086,14 +1106,14 @@
       "version": "2.0.2"
     },
     "objective_c": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
         "name": "objective_c",
-        "sha256": "b7fb95a6d9a4f009edd63dc5ac69f07420b23a16161c6dd8660290b59c602e8e",
+        "sha256": "c965d264fd4b0b4dd402dce9d049b70656bf98d3ca108b9bc55d2544ceadbe5e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.5.0"
+      "version": "9.6.4"
     },
     "open_filex": {
       "dependency": "direct main",
@@ -1110,11 +1130,11 @@
       "dependency": "transitive",
       "description": {
         "name": "package_config",
-        "sha256": "f096c55ebb7deb7e384101542bfba8c52696c1b56fca2eb62827989ef2353bbc",
+        "sha256": "ffcf4cf3d6c0b74ac43708d9f56625506e8a68aa935abe9d267a7330f320eb5d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "3.0.0"
     },
     "path": {
       "dependency": "direct main",
@@ -1130,41 +1150,41 @@
       "dependency": "direct main",
       "description": {
         "name": "path_provider",
-        "sha256": "a7f4874f987173da295a61c181b8ee71dab59b332a486b391babf26a1b884825",
+        "sha256": "0c96a414722bb63f2aa059adef62ff675bb019630b02d45813aedd09669fd413",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.6"
+      "version": "2.1.7"
     },
     "path_provider_android": {
       "dependency": "transitive",
       "description": {
         "name": "path_provider_android",
-        "sha256": "69cbd515a62b94d32a7944f086b2f82b4ac40a1d45bebfc00813a430ab2dabcd",
+        "sha256": "693fca03a13351f1c019085a36e29f5d94d443c175fd0d09b4ff09549842c4e1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.1"
+      "version": "2.3.2"
     },
     "path_provider_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "path_provider_foundation",
-        "sha256": "2a376b7d6392d80cd3705782d2caa734ca4727776db0b6ec36ef3f1855197699",
+        "sha256": "1e1fa79fd9210a9ebda0aa028d002bc12e26aeddedb8df7cc4a0df2f12210359",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.6.0"
+      "version": "2.6.1"
     },
     "path_provider_linux": {
       "dependency": "transitive",
       "description": {
         "name": "path_provider_linux",
-        "sha256": "58c2005f147315b11e9b4a7bc889cd5203e250cba8e3f012dae259b4972b5c16",
+        "sha256": "ecd7eae0db36b742336cf775faffc863214082b931525500eb28eb7e9fd4f498",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.2"
+      "version": "2.2.3"
     },
     "path_provider_platform_interface": {
       "dependency": "transitive",
@@ -1180,11 +1200,11 @@
       "dependency": "transitive",
       "description": {
         "name": "path_provider_windows",
-        "sha256": "bd6f00dbd873bfb70d0761682da2b3a2c2fccc2b9e84c495821639601d81afe7",
+        "sha256": "55c8a9db8b7ff3c0daac6f1072388de2a5b340a7e3b3ce144bb3948f8a371cf3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.0"
+      "version": "2.3.1"
     },
     "permission_handler": {
       "dependency": "direct main",
@@ -1210,51 +1230,51 @@
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_apple",
-        "sha256": "82d31c9b321c45785ccd73bce9c63af17037116193b4000b998a4363059adb6e",
+        "sha256": "9937fe2979530e9b74bf8a7ce76a7b2e79bcf1151eceba048d98d9bb931d7319",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.6.5"
+      "version": "9.7.0"
     },
     "permission_handler_html": {
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_html",
-        "sha256": "6ea98b3f17f60d3b527f2647ed2ab4dc0f6bfe25b22cb1c363f5d8f62252f6ac",
+        "sha256": "1dffed7ec8822bc73bcf3ed63a881557764de8588dc1a8997b5e18ad430705c8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.1.4+1"
+      "version": "0.1.5"
     },
     "permission_handler_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_platform_interface",
-        "sha256": "ed86a61c190258fdd65de395ea0632822e3415c1faec38eae0c31b479c28a531",
+        "sha256": "5aee1ba1f56fc57a221e13ae3d8bf18084d56ecd6cc4d2db341799da8b26cd52",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.4.1"
+      "version": "4.5.0"
     },
     "permission_handler_windows": {
       "dependency": "transitive",
       "description": {
         "name": "permission_handler_windows",
-        "sha256": "210031f00c32d61038fb4175d82dd874a426bfbae2c2af774bd4e5abb5cac755",
+        "sha256": "c508eefdb8525d975a89e4e17d889d0ec6b37540229a81557ae6feda6adf5244",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.4"
+      "version": "0.2.8"
     },
     "petitparser": {
       "dependency": "transitive",
       "description": {
         "name": "petitparser",
-        "sha256": "91bd59303e9f769f108f8df05e371341b15d59e995e6806aefab827b58336675",
+        "sha256": "e26319313eacfffd9bd6050936e8f737348774320a1413df686c5568abfa14f8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.0.2"
+      "version": "7.3.0"
     },
     "pixel_snap": {
       "dependency": "transitive",
@@ -1316,6 +1336,16 @@
       "source": "hosted",
       "version": "6.5.4"
     },
+    "process": {
+      "dependency": "transitive",
+      "description": {
+        "name": "process",
+        "sha256": "4242ba3508d37e01808bdf71ad1d5bb93a8d671bf2e7450e6b1b353fb0808891",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.0.6"
+    },
     "pub_semver": {
       "dependency": "transitive",
       "description": {
@@ -1336,6 +1366,16 @@
       "source": "hosted",
       "version": "1.7.0"
     },
+    "random_access_source": {
+      "dependency": "transitive",
+      "description": {
+        "name": "random_access_source",
+        "sha256": "10bfbf256dd4074756f5f3cbe437f99430eb71c7b19b7839410b0d2cc2b95f1b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.1.0"
+    },
     "recase": {
       "dependency": "transitive",
       "description": {
@@ -1350,31 +1390,31 @@
       "dependency": "transitive",
       "description": {
         "name": "record_use",
-        "sha256": "2551bd8eecfe95d14ae75f6021ad0248be5c27f138c2ec12fcb52b500b3ba1ed",
+        "sha256": "1cb8564af8d43b464294411db9217f5ec04891c6f22ee2c32d73ae05e88a6bd2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.0"
+      "version": "1.1.1"
     },
     "saf_stream": {
       "dependency": "direct main",
       "description": {
         "name": "saf_stream",
-        "sha256": "9a1b6f70527a52f7464c161f9cb05e8d471e71d460b987adbb94b15ed2b0e8cf",
+        "sha256": "7079b1e0403dc86dfe4482da526c2a2627f0449631b621b1a05206e8d26dd404",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.3"
+      "version": "4.1.0"
     },
     "saf_util": {
       "dependency": "direct main",
       "description": {
         "name": "saf_util",
-        "sha256": "c630df86aa412d3c5b715eb941ebefa9c97eefe31395bf45223ba5efb3862a43",
+        "sha256": "32f3ccdb1eaa9be6e873459fca944b04fbc2675848b5f782b5e9fc93e69b9d7f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.1"
+      "version": "3.3.0"
     },
     "share_handler": {
       "dependency": "direct main",
@@ -1461,11 +1501,11 @@
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_foundation",
-        "sha256": "2ec3934efa51e46117f23031cc141b8fc878e8525b94ec1ea4f7f586cf1b47ea",
+        "sha256": "89435cb71ecb1ad1bf29ef73a381f871a06f433d4182b7e2ba7243b02b2c544b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.7"
+      "version": "2.6.2"
     },
     "shared_preferences_linux": {
       "dependency": "transitive",
@@ -1521,21 +1561,21 @@
       "dependency": "transitive",
       "description": {
         "name": "shelf_packages_handler",
-        "sha256": "89f967eca29607c933ba9571d838be31d67f53f6e4ee15147d5dc2934fee1b1e",
+        "sha256": "7b777031586485816f79d8ea15470dcac045aee762d77b930185ae23374721ab",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.2"
+      "version": "3.0.3"
     },
     "shelf_static": {
       "dependency": "transitive",
       "description": {
         "name": "shelf_static",
-        "sha256": "480504af9e5323899c5be26a4f6c2fc4437d50954d39842f0290f4ae733d57b4",
+        "sha256": "fe0820d26d78b824abb2d5bfdecf10606b586144c43b8304402c1c3fb1df62dd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.0"
+      "version": "1.2.1"
     },
     "shelf_web_socket": {
       "dependency": "transitive",
@@ -1557,11 +1597,11 @@
       "dependency": "transitive",
       "description": {
         "name": "source_gen",
-        "sha256": "a603f1fb984a7391ae5978d1b92bfaaa08b350dca5c825256f925818f7943bf5",
+        "sha256": "833ea7d15b5be79949d3d6c077da0267a0bd93c16897b36a771395a91e63086e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.2.4"
+      "version": "4.3.1"
     },
     "source_map_stack_trace": {
       "dependency": "transitive",
@@ -1597,11 +1637,11 @@
       "dependency": "transitive",
       "description": {
         "name": "sqlite3",
-        "sha256": "4c7fe79840389aaeaf05fd093f795b631b5a98e2bd28d54e555c100f4a9c7a1c",
+        "sha256": "8efa54b108f59226dbbadde218c7949e87ebccbe29eb9fa69d3dede486cb1e7d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.5.2"
+      "version": "3.9.3"
     },
     "sqlite3_flutter_libs": {
       "dependency": "direct main",
@@ -1617,21 +1657,21 @@
       "dependency": "transitive",
       "description": {
         "name": "sqlparser",
-        "sha256": "40bdddb306a727be9ce510bd2d2b9a6c9db6c586d846ef7b22e3990a2b24f02d",
+        "sha256": "8ee0cb620ec837a7da200ea55ffd618b19a0090d6e007fbad20122bed6c01de2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.44.5"
+      "version": "0.46.0"
     },
     "stack_trace": {
       "dependency": "transitive",
       "description": {
         "name": "stack_trace",
-        "sha256": "8b27215b45d22309b5cddda1aa2b19bdfec9df0e765f2de506401c071d38d1b1",
+        "sha256": "277654b3034d17ac6f9f1cb5595db011b1d5d41e8806866db28e0abaa101c490",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.12.1"
+      "version": "1.12.2"
     },
     "stream_channel": {
       "dependency": "transitive",
@@ -1667,21 +1707,21 @@
       "dependency": "direct main",
       "description": {
         "name": "super_clipboard",
-        "sha256": "e73f3bb7e66cc9260efa1dc507f979138e7e106c3521e2dda2d0311f6d728a16",
+        "sha256": "9c6a698aa85258a9860123a30802ad5a5c82852008244c5e6c4f589559298da2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.1"
+      "version": "0.10.0-dev.2"
     },
     "super_native_extensions": {
       "dependency": "transitive",
       "description": {
         "name": "super_native_extensions",
-        "sha256": "b9611dcb68f1047d6f3ef11af25e4e68a21b1a705bbcc3eb8cb4e9f5c3148569",
+        "sha256": "cb633ce1150acb2c43e3457f2659a06a77f620f125bf73e15b9217483faf9ec3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.1"
+      "version": "0.10.0-dev.2"
     },
     "term_glyph": {
       "dependency": "transitive",
@@ -1697,31 +1737,41 @@
       "dependency": "direct dev",
       "description": {
         "name": "test",
-        "sha256": "8d9ceddbab833f180fbefed08afa76d7c03513dfdba87ffcec2718b02bbcbf20",
+        "sha256": "de5d145b0afff7921e5e788a880f52d7e5f3ae24068a202f6fd3b58e4ba26323",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.31.0"
+      "version": "1.32.0"
     },
     "test_api": {
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "949a932224383300f01be9221c39180316445ecb8e7547f70a41a35bf421fb9e",
+        "sha256": "0a10344e901e5b2e63819567951cb6a06673ed6b84f40462188ff5a0c41f371f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.11"
+      "version": "0.7.14"
     },
     "test_core": {
       "dependency": "transitive",
       "description": {
         "name": "test_core",
-        "sha256": "1991d4cfe85d5043241acac92962c3977c8d2f2add1ee73130c7b286417d1d34",
+        "sha256": "80f3fb49087454e07e7e07c67578cfdd156c8c3a5227d8b3f47c7b2d019c2e93",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.6.20"
+    },
+    "toml": {
+      "dependency": "transitive",
+      "description": {
+        "name": "toml",
+        "sha256": "35a35f782228656a2af31e8c73d1353cc4ef3d683fd68af1111b44631879c05e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.17"
+      "version": "0.18.0"
     },
     "typed_data": {
       "dependency": "transitive",
@@ -1747,11 +1797,11 @@
       "dependency": "direct main",
       "description": {
         "name": "unorm_dart",
-        "sha256": "b4f4d2aff27d65a5fc37f400d4c09e55d7535359315acbe3b895a9add4de3a23",
+        "sha256": "aed23e9145c2998dfeafc2a0aa6d8d4a44e97427a826db80b587a2d6688f69a8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.3"
+      "version": "0.3.4"
     },
     "url_launcher": {
       "dependency": "direct main",
@@ -1827,31 +1877,31 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_windows",
-        "sha256": "6c5ad3f22cd4c38e089b81963b3cd7bb83b111b2df5dce008bb066162f42e429",
+        "sha256": "6c8c27735f7fe778dce3d6e534d3b480ca58ad82432514c9d8c43bf94290e665",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.6"
+      "version": "3.1.7"
     },
     "uuid": {
       "dependency": "transitive",
       "description": {
         "name": "uuid",
-        "sha256": "9b129329f58692f6e6578329498a8fe9fbe98f090beb764ffbb8ee2eadd01dcd",
+        "sha256": "83dbef912bd344d484f1fabbde8e38e83c81b1a78d77f15d22017325e12ba013",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.6.0"
+      "version": "4.7.0"
     },
     "vector_math": {
       "dependency": "transitive",
       "description": {
         "name": "vector_math",
-        "sha256": "d530bd74fea330e6e364cda7a85019c434070188383e1cd8d9777ee586914c5b",
+        "sha256": "fa49e1674cb84acb900141714e6c6e1f9ae099827c24d141430ff6819db4e1bc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "2.4.4"
     },
     "vm_service": {
       "dependency": "transitive",
@@ -1877,11 +1927,11 @@
       "dependency": "transitive",
       "description": {
         "name": "web",
-        "sha256": "868d88a33d8a87b18ffc05f9f030ba328ffefba92d6c127917a2ba740f9cfe4a",
+        "sha256": "e119e82ac4795c7925103b7cf3768191f33941b99e7ccffbd6c645201d9f606b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.1"
+      "version": "1.1.2"
     },
     "web_socket": {
       "dependency": "transitive",
@@ -1937,11 +1987,11 @@
       "dependency": "transitive",
       "description": {
         "name": "windows_file_picker",
-        "sha256": "cd1be37ada0abcfaa55bddb7410e8515844e35cd77669c35d9a28a15722299d8",
+        "sha256": "b71e85917b0ec2bae23c2c08336c22384590231e6572cc61b6e1060eff66c892",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.2"
+      "version": "2.2.0"
     },
     "xdg_directories": {
       "dependency": "transitive",
@@ -1957,11 +2007,11 @@
       "dependency": "transitive",
       "description": {
         "name": "xml",
-        "sha256": "67f0aff7be013d107995e9b75bf4e7f2c3ef2dfdb2c8e68024bba0a7fd5756a4",
+        "sha256": "e50aca797a31e0cc84de6fad87088c28adc6ea9f0cc41528c4218024e2253f59",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.0.1"
+      "version": "7.2.0"
     },
     "yaml": {
       "dependency": "transitive",
@@ -1972,10 +2022,20 @@
       },
       "source": "hosted",
       "version": "3.1.4"
+    },
+    "yaml_edit": {
+      "dependency": "transitive",
+      "description": {
+        "name": "yaml_edit",
+        "sha256": "07c9e63ba42519745182b88ca12264a7ba2484d8239958778dfe4d44fe760488",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.2.4"
     }
   },
   "sdks": {
-    "dart": ">=3.12.0 <4.0.0",
-    "flutter": ">=3.44.0"
+    "dart": ">=3.14.0 <4.0.0",
+    "flutter": ">=3.47.0"
   }
 }
diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
index 33288509712a..4aa2da174204 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
@@ -24,6 +24,8 @@ let
         }.so";
         sha256 =
           {
+            _3_9_3-aarch64-linux = "sha256-LAr16MY6dUj2RywYO4kA/UU+a1HyeQZWcWpehviv5ts=";
+            _3_9_3-x86_64-linux = "sha256-Y4n6W5ehWN5BhsfK/u4SslZDbpKfCpM+dL1tucEAzAw=";
             _3_9_2-aarch64-linux = "sha256-J0qIEIBmr+Q/+XNKuiAl8KVZWnvI2sGiwXJZTiO/bQQ=";
             _3_9_2-x86_64-linux = "sha256-nqFuWMFINfKJNuBPI51NolZuZ7fS8T+2y36K2rZiyYw=";
             _3_9_1-aarch64-linux = "sha256-scnT0Lcjjc1YKwLNTbyh3x7FtN2HhpJaTauHQOZevVk=";
diff --git a/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/build.dart b/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/build.dart
new file mode 100644
index 000000000000..1cbdaa8a41c5
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/build.dart
@@ -0,0 +1,19 @@
+import 'package:code_assets/code_assets.dart';
+import 'package:hooks/hooks.dart';
+
+// The Rust library is prebuilt by the Nix source builder and shipped in lib/.
+void main(List<String> args) async {
+  await build(args, (input, output) async {
+    if (!input.config.buildCodeAssets) return;
+    final root = input.packageRoot.toFilePath();
+    final separator = root.endsWith('/') ? '' : '/';
+    output.assets.code.add(
+      CodeAsset(
+        package: input.packageName,
+        name: 'super_native_extensions_native',
+        linkMode: DynamicLoadingBundled(),
+        file: Uri.file('$root${separator}lib/libsuper_native_extensions_native.so'),
+      ),
+    );
+  });
+}
diff --git a/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix b/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
index d1fd067aa7e0..ad300b9c1d07 100644
--- a/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/super_native_extensions/default.nix
@@ -34,6 +34,7 @@ let
 
     cargoHash =
       rec {
+        _0_10_0-dev_2 = "sha256-PbmAtRQpUJjWTsIVao87ywNCAGiZCB2Np6Ig7yh6c5Y=";
         _0_9_1 = _0_9_0-dev_6;
         _0_9_0-dev_6 = "sha256-1yJIbBxScmkCwy/e+/z2cYA8qQBfT0yoIBmOSPVd4h4=";
         _0_9_0-dev_5 = _0_8_22;
@@ -61,7 +62,11 @@ let
       gtk3
     ];
 
-    passthru.libraryPath = "lib/libsuper_native_extensions.so";
+    passthru.libraryPath =
+      if lib.versionAtLeast version "0.10.0" then
+        "lib/libsuper_native_extensions_native.so"
+      else
+        "lib/libsuper_native_extensions.so";
   };
 
   fakeCargokitCmake = writeText "FakeCargokit.cmake" ''
@@ -88,8 +93,18 @@ stdenv.mkDerivation {
     else
       pushd $out
     fi
-    chmod +rwx cargokit/cmake/cargokit.cmake
-    cp ${fakeCargokitCmake} cargokit/cmake/cargokit.cmake
+    chmod -R u+w .
+    ${
+      if lib.versionAtLeast version "0.10.0" then
+        ''
+          install -Dm755 ${rustDep}/${rustDep.passthru.libraryPath} lib/libsuper_native_extensions_native.so
+          install -m755 ${./build.dart} hook/build.dart
+        ''
+      else
+        ''
+          install -m755 ${fakeCargokitCmake} cargokit/cmake/cargokit.cmake
+        ''
+    }
     popd
 
     runHook postInstall
