From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubioath-flutter: 7.5.0 -> 7.5.2
Date: Mon, 21 Dec 2026 04:41:17 +0000
Message-ID: <605337.patch.eccaf3201a25@nixpkgs.nixlore.dev>
In-Reply-To: <605337@nixpkgs.nixlore.dev>
References: <605337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605337/commits/eccaf3201a25962583c43703dfa2968bec0fcd26
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yubioath-flutter/helper.nix   |   2 +-
 pkgs/by-name/yu/yubioath-flutter/package.nix  |   4 +-
 .../yu/yubioath-flutter/pubspec.lock.json     | 150 +++++++++++-------
 3 files changed, 93 insertions(+), 63 deletions(-)

diff --git a/pkgs/by-name/yu/yubioath-flutter/helper.nix b/pkgs/by-name/yu/yubioath-flutter/helper.nix
index ec77a331e00c..a11665f46587 100644
--- a/pkgs/by-name/yu/yubioath-flutter/helper.nix
+++ b/pkgs/by-name/yu/yubioath-flutter/helper.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage {
 
   sourceRoot = "${src.name}/helper";
 
-  cargoHash = "sha256-EDCidHMOwXzUv3YUZAL8gdtV3HyS9CLQzT4/D+YF2ss=";
+  cargoHash = "sha256-VeQiGySzWpW0Nh5QG4ADAKGrXcafzzFp7bFVSMBPjv8=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
diff --git a/pkgs/by-name/yu/yubioath-flutter/package.nix b/pkgs/by-name/yu/yubioath-flutter/package.nix
index 297da6e87fcd..cae8b4d326a8 100644
--- a/pkgs/by-name/yu/yubioath-flutter/package.nix
+++ b/pkgs/by-name/yu/yubioath-flutter/package.nix
@@ -15,13 +15,13 @@
 
 flutter347.buildFlutterApplication (finalAttrs: {
   pname = "yubioath-flutter";
-  version = "7.5.0";
+  version = "7.5.2";
 
   src = fetchFromGitHub {
     owner = "Yubico";
     repo = "yubioath-flutter";
     tag = finalAttrs.version;
-    hash = "sha256-QBxb5xm2K7UaAhK7UwIlIrLQNkERc0jpBQEhv1/Z/9s=";
+    hash = "sha256-tSfZ/CybJePzGxcfdCiUSdV0II+Au0iT+sU9+K5yWRQ=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/by-name/yu/yubioath-flutter/pubspec.lock.json b/pkgs/by-name/yu/yubioath-flutter/pubspec.lock.json
index 5b369c72af66..7159c97352d7 100644
--- a/pkgs/by-name/yu/yubioath-flutter/pubspec.lock.json
+++ b/pkgs/by-name/yu/yubioath-flutter/pubspec.lock.json
@@ -4,31 +4,31 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "9bfb8122e2505aca17219018593c384a87166cfe860d11c7ae927e7f978eb05f",
+        "sha256": "1c5591cc6f252d5f440d96ab87c03e43504be552a3fa49d7cb7563f04c51fb0a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "110.0.0"
+      "version": "111.0.0"
     },
     "analysis_server_plugin": {
       "dependency": "transitive",
       "description": {
         "name": "analysis_server_plugin",
-        "sha256": "b94419fc81828edb7870340cb64b8648e9515613d7647309d3d0ea605c6d1f95",
+        "sha256": "1ff5b5f6bc3d4091ffbc4da2ca9a5de36b49d590332d94e502d0746e80b3d64e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.25"
+      "version": "0.3.26"
     },
     "analyzer": {
       "dependency": "direct dev",
       "description": {
         "name": "analyzer",
-        "sha256": "74c36179c4de542efea24c9dff78324375e4b118a2c1e14e8a7659f457947f8d",
+        "sha256": "6c39bd5486a310e56217bed7cb1691377959f31be4227e41750107db7e6dd55c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "14.6.0"
+      "version": "14.7.0"
     },
     "analyzer_buffer": {
       "dependency": "transitive",
@@ -44,31 +44,31 @@
       "dependency": "transitive",
       "description": {
         "name": "analyzer_plugin",
-        "sha256": "d218f0916ff564cfd9dd032d11e5a990059cb66f88cc741ec6e5e55abdebefcc",
+        "sha256": "8929dfe59ae5ea8e012f1238e368875642370beabffd15d4048545544ae44aa8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.14.19"
+      "version": "0.14.20"
     },
     "android_file_picker": {
       "dependency": "transitive",
       "description": {
         "name": "android_file_picker",
-        "sha256": "03d3dd3cb578ab26b1e528aeea27bf6b976942f5a24e3da82d270369b8e161a8",
+        "sha256": "a4231d430c2d4f21a5024b69e7830309db79eac8ad20ddad03e7e721db42acb4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.2"
+      "version": "2.2.2"
     },
     "archive": {
       "dependency": "direct main",
       "description": {
         "name": "archive",
-        "sha256": "0d58d1fa1fddf6588251ccf2819f3fb3b6d0452c1b2813ac7413a05592bfbefe",
+        "sha256": "2fda90592c0afd219c5e285618a98da835cd10df38372666093d25dfe457a2d0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.5.2"
+      "version": "4.7.1"
     },
     "args": {
       "dependency": "direct main",
@@ -154,21 +154,21 @@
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
@@ -190,6 +190,16 @@
       "source": "hosted",
       "version": "2.0.4"
     },
+    "cli_util": {
+      "dependency": "transitive",
+      "description": {
+        "name": "cli_util",
+        "sha256": "d074d976edc0137e8730a064b22c8e5ea25c7ef7dde32bd94ab736934fb815f5",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.6.2"
+    },
     "clock": {
       "dependency": "transitive",
       "description": {
@@ -214,11 +224,11 @@
       "dependency": "transitive",
       "description": {
         "name": "code_assets",
-        "sha256": "828110d598123b5ea96c00c9f3c72105bf79f8ee36c20a39b26209ade421ec57",
+        "sha256": "1ef22a0be3af9370bd9481ac76db114db92bfe75d5ca2b2d7bc911764478a4d9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.0"
+      "version": "2.2.0"
     },
     "collection": {
       "dependency": "direct main",
@@ -260,6 +270,16 @@
       "source": "hosted",
       "version": "3.0.8"
     },
+    "cupertino_ui": {
+      "dependency": "transitive",
+      "description": {
+        "name": "cupertino_ui",
+        "sha256": "c3eaf7f5bdfee36deb0b14a4cbf7602f1b6b8d8b8576b81f38fc08c25881c94c",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.7"
+    },
     "dart_style": {
       "dependency": "transitive",
       "description": {
@@ -304,11 +324,11 @@
       "dependency": "transitive",
       "description": {
         "name": "equatable",
-        "sha256": "3bce007a596ff8b3119c45d68aaef631272537c03d30e5d4534dd24bf4c5eaa2",
+        "sha256": "ea36e500cbf0ec18361deabca755434f73e42fe53c5130021c7e2d6b5ebe1702",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.0"
+      "version": "3.0.0"
     },
     "fake_async": {
       "dependency": "transitive",
@@ -354,51 +374,51 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "e67f1bcbef00f8b28f3b6ce09a1f0d2d9de37cf1e1e7e73b70df7a20d3eee8be",
+        "sha256": "5b99250437a4d34ee2cdc0686924452103540eaa1c248094b63f07f9d7216f6c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "13.3.0"
+      "version": "13.4.1"
     },
     "file_picker_darwin": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_darwin",
-        "sha256": "13e731433fb3e59c1aff5a1197e41c5c5f930fad16342d101579086271a70d7b",
+        "sha256": "34e3344225bccfa1d45a8af025da58702f13efecad67b763dc0eb2691f388afb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.0"
+      "version": "2.5.2"
     },
     "file_picker_linux": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_linux",
-        "sha256": "e7db600f50672ce5ebbe422ac0906e0f3d2a476188cc93e7126afee12bf08063",
+        "sha256": "cf3889644e8e54551f5c3a4f98b6b6ef5f0ef85c07d2a0c1a969538983be2f9b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.0.5"
     },
     "file_picker_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_platform_interface",
-        "sha256": "336e7168306834a2b68e6168ed768e00d3fabeac23154d5793e277ca9f97cf20",
+        "sha256": "a2ef71c4628f92a4471d424576e3bf7042b40a2683c9f9a0e3033a7fc7f7763c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.2.0"
+      "version": "4.3.0"
     },
     "file_picker_web": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_web",
-        "sha256": "a2288008280aabe371aff029466b3405e60838e0a1d714767488c59b926c8b8c",
+        "sha256": "97f7085e3c4f5724595bbd94e8f380f7a690e9066140a5fb711e97ac45a02008",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.2.0"
+      "version": "4.2.2"
     },
     "fixnum": {
       "dependency": "transitive",
@@ -442,11 +462,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_riverpod",
-        "sha256": "2b7f9d2a3c730ac1a98221b420cef966b990fca7ab546ede324642ca57a533e3",
+        "sha256": "2ae1a93a868ae5f2d5358f521a4bfae0da7a3bfe77a60515ab5c28953b50557f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.3"
+      "version": "3.5.0"
     },
     "flutter_test": {
       "dependency": "direct dev",
@@ -576,21 +596,21 @@
       "dependency": "transitive",
       "description": {
         "name": "jni",
-        "sha256": "6b9ca0602fef0230e83149afbe3f9f8227e94f2bbe84a1da4f14d699742f402d",
+        "sha256": "19764f78f6b9e0d40f6395b04649d1046eb57f5ccf05afce50cc63e5a82777b0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.0"
+      "version": "1.2.1"
     },
     "jni_flutter": {
       "dependency": "transitive",
       "description": {
         "name": "jni_flutter",
-        "sha256": "0dd33d67797560f66e961a6053882d4df54bd345bf063b8fe7ea133f7ad8b191",
+        "sha256": "586594ad345b403bda8a794b0b8a9e34298238b86c2a7d7f15160b092fe9ef3d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.4+1"
+      "version": "1.1.0"
     },
     "jni_util": {
       "dependency": "transitive",
@@ -731,6 +751,16 @@
       "source": "hosted",
       "version": "4.2960.0"
     },
+    "material_ui": {
+      "dependency": "transitive",
+      "description": {
+        "name": "material_ui",
+        "sha256": "a6b19012df437a356cbc01f8ea22a105e07194c47c9a6009da0032a0ce35c4ab",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.11.1"
+    },
     "meta": {
       "dependency": "direct dev",
       "description": {
@@ -765,11 +795,11 @@
       "dependency": "transitive",
       "description": {
         "name": "objective_c",
-        "sha256": "5c80c2ad6e2c0397de5db38c6d653e69616a3397e13aa7633bf39eb668f2041b",
+        "sha256": "c965d264fd4b0b4dd402dce9d049b70656bf98d3ca108b9bc55d2544ceadbe5e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.6.2"
+      "version": "9.6.4"
     },
     "package_config": {
       "dependency": "transitive",
@@ -865,21 +895,21 @@
       "dependency": "direct dev",
       "description": {
         "name": "patrol_finders",
-        "sha256": "8608cdacaab90a3b00ecd7b09df11f13a62b01dea13c211b9f13fd86854e103a",
+        "sha256": "e8ea4cecb135e00e9a41b398384a8f9f963576fcd08b0808cc688807f4f2b391",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.6.0"
+      "version": "3.7.1"
     },
     "patrol_log": {
       "dependency": "transitive",
       "description": {
         "name": "patrol_log",
-        "sha256": "3d91c93e8d0ed19cb12d4b27aa24eca7294e0a48d9d8445505c9775feb5fde2d",
+        "sha256": "eb7dbb4c7e679410bd9f4b349bbf0da4a56e5a2efe718613e268fa26f4b7bf41",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.10.1"
+      "version": "0.10.2"
     },
     "petitparser": {
       "dependency": "transitive",
@@ -925,11 +955,11 @@
       "dependency": "transitive",
       "description": {
         "name": "posix",
-        "sha256": "6312deb534ce3812a1b454143740ffe721a17dc3a33bfc978f3a6d7bc5833edf",
+        "sha256": "613646d076944f3acc125830af935b48d4b8a57a388691547bbfd25b434f4d63",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.5.3"
+      "version": "6.5.4"
     },
     "process": {
       "dependency": "transitive",
@@ -984,11 +1014,11 @@
       "dependency": "transitive",
       "description": {
         "name": "riverpod",
-        "sha256": "484dfc873ea4c4f4240e5635444fa066f87b07862b7279ebd004a2b71fba4b7a",
+        "sha256": "24cbce92e87088cae0dd06caac3876c0b3abfd084901e7a93a3254d6daf4937d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.3"
+      "version": "3.5.0"
     },
     "screen_retriever": {
       "dependency": "direct main",
@@ -1054,21 +1084,21 @@
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_android",
-        "sha256": "33b38b07d9ac7d16aff0426c61418752fd3e7a8c7dc8be786c875d6ce673b002",
+        "sha256": "137dedccacb394b8f470d6c9b435ffc3d33faaa6ce2949c4f54a61007d64396d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.4"
+      "version": "2.5.5"
     },
     "shared_preferences_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_foundation",
-        "sha256": "4e396ac6f8751ab7d2d6e27f22f32c8350b07006028d534f5221503382f1fa69",
+        "sha256": "89435cb71ecb1ad1bf29ef73a381f871a06f433d4182b7e2ba7243b02b2c544b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.6.1"
+      "version": "2.6.2"
     },
     "shared_preferences_linux": {
       "dependency": "transitive",
@@ -1290,11 +1320,11 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_android",
-        "sha256": "611e87fb320b70d1dd721dc46af89c98aceccea9b31fde49e084591414e0c610",
+        "sha256": "b8073b1e5173d63afe1a18985a75896d72f759d3bc1817eb1ae8d26e8527cceb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.33"
+      "version": "6.3.35"
     },
     "url_launcher_ios": {
       "dependency": "transitive",
@@ -1370,31 +1400,31 @@
       "dependency": "direct main",
       "description": {
         "name": "vector_graphics",
-        "sha256": "0964703d02677ac8636b4aef95de0b7e816224ff0082908c2c950529cb9a2f5e",
+        "sha256": "06081e4f2d8f17c306aa58989520694b463ad411bc7c7b93e76afa3e41ca17ac",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.4"
+      "version": "1.3.1"
     },
     "vector_graphics_codec": {
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics_codec",
-        "sha256": "99fd9fbd34d9f9a32efd7b6a6aae14125d8237b10403b422a6a6dfeac2806146",
+        "sha256": "023f3afd1b08d040406e7ccc324f5173c04762a59e374f29d04cef00a4940742",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.13"
+      "version": "1.2.0"
     },
     "vector_graphics_compiler": {
       "dependency": "direct main",
       "description": {
         "name": "vector_graphics_compiler",
-        "sha256": "40c92d6de05024a337a6f25feff931e1480c76cb0bb35fc37553c48951526b2f",
+        "sha256": "4a3f1ed88eb49c0ce9de15832256a3681eb4ce03350375ba588b5918ea3ed60a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.3"
+      "version": "1.3.7"
     },
     "vector_math": {
       "dependency": "transitive",
@@ -1491,11 +1521,11 @@
       "dependency": "transitive",
       "description": {
         "name": "windows_file_picker",
-        "sha256": "18452aa293de3b6961c6d05b0e71b4be7bb90c67635abdd3aa5c4e75dd875072",
+        "sha256": "cd1be37ada0abcfaa55bddb7410e8515844e35cd77669c35d9a28a15722299d8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.1"
+      "version": "2.0.2"
     },
     "xdg_directories": {
       "dependency": "transitive",
