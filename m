From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fluffychat: 2.11.5 -> 2.12.0
Date: Fri, 25 Dec 2026 23:00:51 +0000
Message-ID: <607431.patch.97f778739c4b@nixpkgs.nixlore.dev>
In-Reply-To: <607431@nixpkgs.nixlore.dev>
References: <607431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607431/commits/97f778739c4b9be51c7aecfd5373686e877ead06
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225230051.jwvXED_JfqdVkkrPVn7VyrkFyC3sXXZmm4vbYeflibU@z>

needed to upgrade to flutter 3.50
---
 pkgs/by-name/fl/fluffychat/package.nix       |  14 +-
 pkgs/by-name/fl/fluffychat/pubspec.lock.json | 399 +++++++++----------
 2 files changed, 204 insertions(+), 209 deletions(-)

diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
index 00c9c3f9ff4a..be5df57e64cb 100644
--- a/pkgs/by-name/fl/fluffychat/package.nix
+++ b/pkgs/by-name/fl/fluffychat/package.nix
@@ -2,36 +2,40 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  flutter347,
+  flutter350,
   imagemagick,
   webkitgtk_4_1,
   copyDesktopItems,
   makeDesktopItem,
   callPackage,
-  vodozemac-wasm ? callPackage ./vodozemac-wasm.nix { flutter = flutter347; },
+  vodozemac-wasm ? callPackage ./vodozemac-wasm.nix { flutter = flutter350; },
   targetFlutterPlatform ? "linux",
 }:
 
 let
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 in
-flutter347.buildFlutterApplication (
+flutter350.buildFlutterApplication (
   finalAttrs:
   rec {
     pname = "fluffychat-${targetFlutterPlatform}";
-    version = "2.11.5";
+    version = "2.12.0";
 
     src = fetchFromGitHub {
       owner = "krille-chan";
       repo = "fluffychat";
       tag = "v${version}";
-      hash = "sha256-hyLBN+qrBuJ/mQ3YeHYML3ZcIV4lYKzo6RlwlcU3+J0=";
+      hash = "sha256-QtFm/OfLcLPkBH9Tsiw6E6OAc9QPW0ROH94yvu7NAio=";
     };
 
     inherit pubspecLock;
 
     inherit targetFlutterPlatform;
 
+    gitHashes = {
+      flutter_callkit_incoming = "sha256-12y0IvRFetUS8/Q4kwASaMI21YM8gxAe/gvYTFQYyxw=";
+    };
+
     meta = {
       description = "Chat with your friends (matrix client)";
       homepage = "https://fluffychat.im/";
diff --git a/pkgs/by-name/fl/fluffychat/pubspec.lock.json b/pkgs/by-name/fl/fluffychat/pubspec.lock.json
index d5826aa58853..9a9f08a11fe9 100644
--- a/pkgs/by-name/fl/fluffychat/pubspec.lock.json
+++ b/pkgs/by-name/fl/fluffychat/pubspec.lock.json
@@ -4,51 +4,51 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "1dd467c7e56541bea70bbd35d537e3aa12dfba81f39e2a75bb6a61fc5595985b",
+        "sha256": "1c5591cc6f252d5f440d96ab87c03e43504be552a3fa49d7cb7563f04c51fb0a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "97.0.0"
+      "version": "111.0.0"
     },
     "analysis_server_plugin": {
       "dependency": "transitive",
       "description": {
         "name": "analysis_server_plugin",
-        "sha256": "0dfddfb7e765a3d4583c185a0b755f59844c862affc88d2496ceac7a1a3d3659",
+        "sha256": "1ff5b5f6bc3d4091ffbc4da2ca9a5de36b49d590332d94e502d0746e80b3d64e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.11"
+      "version": "0.3.26"
     },
     "analyzer": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer",
-        "sha256": "041602214e3ec5a02ba85c08fe8e381aa25ac5367db17d03fbb6d22d851d4bba",
+        "sha256": "6c39bd5486a310e56217bed7cb1691377959f31be4227e41750107db7e6dd55c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.0.0"
+      "version": "14.7.0"
     },
     "analyzer_plugin": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer_plugin",
-        "sha256": "06d68a8c9e7302fa44c45aba77d792b6926430a47e0cf82abf6b90436a70d9f4",
+        "sha256": "8929dfe59ae5ea8e012f1238e368875642370beabffd15d4048545544ae44aa8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.14.5"
+      "version": "0.14.20"
     },
     "android_file_picker": {
       "dependency": "transitive",
       "description": {
         "name": "android_file_picker",
-        "sha256": "14ab27769b54c48d5a8a71aa9858372b7a3ae77572ea0a8aee744643c5d8c53d",
+        "sha256": "f7f2815a7da15596137b59ab398475d03d3f85f498b505432dce09fce0a942da",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.4.1"
     },
     "ansicolor": {
       "dependency": "transitive",
@@ -64,11 +64,11 @@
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
       "dependency": "transitive",
@@ -224,11 +224,11 @@
       "dependency": "direct main",
       "description": {
         "name": "chewie",
-        "sha256": "56b6641693ddd72f0cd54ddfedf4f3e9390e6d7b7b22dc2503b7e6ad91476f7f",
+        "sha256": "b4b0b9114c04142ffdbeea3890e0ae0280aef2cfaabb4d4c1d777b86cfb22496",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.17.2"
+      "version": "1.18.1"
     },
     "cli_config": {
       "dependency": "transitive",
@@ -244,21 +244,21 @@
       "dependency": "transitive",
       "description": {
         "name": "cli_util",
-        "sha256": "ff6785f7e9e3c38ac98b2fb035701789de90154024a75b6cb926445e83197d1c",
+        "sha256": "71e43f1976c3eae2d9468a5b4d6600bf8cae61508b87f27fa1799228935d48ab",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.4.2"
+      "version": "0.5.2"
     },
     "clock": {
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
       "dependency": "transitive",
@@ -384,21 +384,21 @@
       "dependency": "direct main",
       "description": {
         "name": "cupertino_ui",
-        "sha256": "ea0b8170b40a86262b2fc21ac0625303f52df209dbf6fccc2b98b27eff44f6ce",
+        "sha256": "97e193a476a8aae209594f9378dfffe4912ab9a4fe9616a8caacdcb788a8133f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.2"
+      "version": "1.1.8"
     },
     "dart_code_linter": {
       "dependency": "direct dev",
       "description": {
         "name": "dart_code_linter",
-        "sha256": "56b42311d0e83a09521d2273eae34f87ebe12afc1390e2998de39b63d8d03b7b",
+        "sha256": "e58ef6fd370c31d70db6e9b62b2108c2bb3f7319c5eb532b43e72bf43522ca8d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.4.2"
+      "version": "4.4.5"
     },
     "dart_earcut": {
       "dependency": "transitive",
@@ -434,21 +434,21 @@
       "dependency": "transitive",
       "description": {
         "name": "dart_style",
-        "sha256": "29f7ecc274a86d32920b1d9cfc7502fa87220da41ec60b55f329559d5732e2b2",
+        "sha256": "a0e4f65339b31eb6a9e6a12e14b4682a48d46fbc54a82f4a702396fbdbac63a7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.7"
+      "version": "3.1.14"
     },
     "dart_webrtc": {
       "dependency": "transitive",
       "description": {
         "name": "dart_webrtc",
-        "sha256": "f6d615bddea5e458ce180a914f3055c234ffb52fb7397a51b3491e76d6d7edb2",
+        "sha256": "bf1e7e199af4668f874b4e49fa3cecc5ef6cbc374966ea41668d1bab62c924a2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.8.1"
+      "version": "1.9.0"
     },
     "dbus": {
       "dependency": "transitive",
@@ -474,11 +474,11 @@
       "dependency": "transitive",
       "description": {
         "name": "desktop_webview_window",
-        "sha256": "b6fdae2cbf9571879b1761c12f27facaf82e22d0bdc74d049907c2a09a432957",
+        "sha256": "1bd3f4276d7594d9e1600782f72dbbf773a2019fa0e9a8d421d7df2f5a9b63cc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.0"
+      "version": "0.4.3"
     },
     "device_info_plus": {
       "dependency": "direct main",
@@ -564,51 +564,51 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "98c0b156b6380ba55bc767a14e2e6b3feb246e713ad40092424596fa79005bea",
+        "sha256": "97854995ab7735490bb57036332a65f035810141d370676ddec816fd361b2e38",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "13.1.0"
+      "version": "13.6.3"
     },
     "file_picker_darwin": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_darwin",
-        "sha256": "51aef9f4c80449c736e7cc02198675fda73689f0bd45a84da642cfeab0250d46",
+        "sha256": "aaba39cfab1d393faeb2ab1dd7acbf5e7e0ec72d5dda536fced126a3a34a4e18",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.2"
+      "version": "2.7.1"
     },
     "file_picker_linux": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_linux",
-        "sha256": "e7db600f50672ce5ebbe422ac0906e0f3d2a476188cc93e7126afee12bf08063",
+        "sha256": "bb50ad23ba926b90b572705a7d13e1db4d84261e841d09d72218a749b292b678",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.1.0"
     },
     "file_picker_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_platform_interface",
-        "sha256": "bbdc085a6f168e63f147e9ce8988f79fa0800a58e7f25a48f762c60837107ba5",
+        "sha256": "9d94eb4c82bb1cc49a986fe8c463f320c65b429c0b47caa1d3e857645babb8d4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.0"
+      "version": "4.5.0"
     },
     "file_picker_web": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_web",
-        "sha256": "b3004268da0c1b52baa18df430e7ec4438194de855a807d26b447cbf07ef3496",
+        "sha256": "8a1ed3d12401f10ec42a91a568b30207e7937a5a116956b83ba9301344c6da59",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.0"
+      "version": "4.4.0"
     },
     "file_selector": {
       "dependency": "direct main",
@@ -709,11 +709,12 @@
     "flutter_callkit_incoming": {
       "dependency": "direct main",
       "description": {
-        "name": "flutter_callkit_incoming",
-        "sha256": "2d47db2e8d32d333e0352d37b0a4e643f606a54f8a541db17af7c42f18c58318",
-        "url": "https://pub.dev"
+        "path": ".",
+        "ref": "77d5fa7b56ea33c8f2f961999a547bb9b1f7dbe4",
+        "resolved-ref": "77d5fa7b56ea33c8f2f961999a547bb9b1f7dbe4",
+        "url": "https://github.com/JuanCordovaLazo/flutter_callkit_incoming.git"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "3.1.6"
     },
     "flutter_driver": {
@@ -732,16 +733,6 @@
       "source": "hosted",
       "version": "11.0.3"
     },
-    "flutter_launcher_icons": {
-      "dependency": "direct dev",
-      "description": {
-        "name": "flutter_launcher_icons",
-        "sha256": "10f13781741a2e3972126fae08393d3c4e01fa4cd7473326b94b72cf594195e7",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.14.4"
-    },
     "flutter_linkify": {
       "dependency": "direct main",
       "description": {
@@ -766,51 +757,51 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_local_notifications",
-        "sha256": "9ee28742343dd13df758bb4185e8ded37ac2d1aeca6648c3ba7862c99797517e",
+        "sha256": "2b7579556c117b535ef83835798a7f3c4003dc892a888a4a99f2107bca7b6675",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "22.3.2"
+      "version": "23.0.4"
     },
     "flutter_local_notifications_linux": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_local_notifications_linux",
-        "sha256": "3b89a4bf095fa5f8a99beeabf982c5bd506c3ad25e7b9e61da945e994dc5b615",
+        "sha256": "bcbcf3c15e33b6866805092308f5f6ef27e1191874f6a92ef59213a0812a79a2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.0.2"
+      "version": "9.0.0"
     },
     "flutter_local_notifications_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_local_notifications_platform_interface",
-        "sha256": "43c3761d916c9bd3d5c7ebbc44d82f4990329840c0c5d62ad5260cc1b5d399bd",
+        "sha256": "4a49db4ce3d633ebc85c85b5fa959572600ec10bd097419c454579444308a0a0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "12.2.0"
+      "version": "13.0.0"
     },
     "flutter_local_notifications_web": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_local_notifications_web",
-        "sha256": "516afaf97a2d1e67a036c6617321b00d205d72f7a67b6eccf936cd565f985878",
+        "sha256": "ef117694fbfcd82308ab0e324cfc9282fa50c192e24ec54a58173ae327ebc544",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.0"
+      "version": "2.0.0"
     },
     "flutter_local_notifications_windows": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_local_notifications_windows",
-        "sha256": "6f43bdd03b171b7a90f22647506fea33e2bb12294b7c7c7a3d690e960a382945",
+        "sha256": "8e80ac29433c71e267493b397457e3a8430c5c1d9c76bb58a6971c016cdba3d7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.1"
+      "version": "4.0.1"
     },
     "flutter_localizations": {
       "dependency": "direct main",
@@ -822,11 +813,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_map",
-        "sha256": "9bbe5472f66ae648d2ca2efbce97fcaa04e71261fabd3e062f26728222d7f767",
+        "sha256": "03964e00eb62e4a067065dab6863dca444991d8e6b14676d321e2e2cbd9da4a6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.3.2"
+      "version": "8.4.0"
     },
     "flutter_new_badger": {
       "dependency": "direct main",
@@ -882,11 +873,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_secure_storage_linux",
-        "sha256": "a5f35ddab43cf5c8215d2feb4ce1957851f28c5c37e6f04335066a0602087bf5",
+        "sha256": "caa75bd78f017422912e3a904933113b2428eb79f981ac37acd2dd2a700458ea",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.1"
+      "version": "3.0.3"
     },
     "flutter_secure_storage_platform_interface": {
       "dependency": "transitive",
@@ -922,11 +913,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_shortcuts_new",
-        "sha256": "16ee1c8a9bc9586b5117ebb774a8ff6b396f856743e97251eb483c4dc5769d7f",
+        "sha256": "2374c92acba166f7f390547bec43141a41a4626440182acb4ab663b602ef9f56",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.1.0"
     },
     "flutter_test": {
       "dependency": "direct dev",
@@ -938,31 +929,41 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_vodozemac",
-        "sha256": "209e7661da113a5f889ae55d574c48f245145def64df9a9fcac04d147e6f9d4e",
+        "sha256": "2849dcd1ceb057f172bfa97ad949925e92e2276c69c3d98b998766fc932e93fc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.8.1"
+      "version": "0.10.0"
     },
     "flutter_web_auth_2": {
       "dependency": "direct main",
       "description": {
         "name": "flutter_web_auth_2",
-        "sha256": "a7655829251ee63aae64a748f8512f36670d8eba4657b0055cdf5ef304a9d164",
+        "sha256": "05c0b09cbdb0f98b528d21fb4ba5711652e9d92697412f96ad4c327ed5090f9f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.0"
+      "version": "6.1.0"
+    },
+    "flutter_web_auth_2_desktop_webview": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_web_auth_2_desktop_webview",
+        "sha256": "461aa4a80bb99e9344ac3536fc80a3f79773d96c38575eb7363e7b3e95044f7d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "6.0.1"
     },
     "flutter_web_auth_2_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_web_auth_2_platform_interface",
-        "sha256": "ba0fbba55bffb47242025f96852ad1ffba34bc451568f56ef36e613612baffab",
+        "sha256": "bb8ddc6344bc9f3b61e6ea9ef6830dd97cd4cc8aeda78281972ccf07e659127d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.0.0"
+      "version": "6.0.0"
     },
     "flutter_web_plugins": {
       "dependency": "transitive",
@@ -974,11 +975,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_webrtc",
-        "sha256": "ebf5ceef2897caae425ed65a38b2961c29d9d9a626159418ed460e1a65038c00",
+        "sha256": "be21e23bface65e18ed01ee912c6f2d5619f3fcee630755a2d76a2c22509d1af",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.6.2+hotfix.4"
+      "version": "1.7.0"
     },
     "frontend_server_client": {
       "dependency": "transitive",
@@ -1010,71 +1011,71 @@
       "dependency": "direct main",
       "description": {
         "name": "geolocator",
-        "sha256": "4e41ad6bc072364ff01822531dac47936c065e5bf8f928f240a25bb51256ada0",
+        "sha256": "21a6edcc4f265686b0a2662c0bd0e111b3351a8c83c8bcc7f9f86978ec4c7223",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "14.1.1"
+      "version": "14.2.0"
     },
     "geolocator_android": {
       "dependency": "transitive",
       "description": {
         "name": "geolocator_android",
-        "sha256": "1be90ea8aaaf9db8e7816b4fe0387f082ee8b5cf03355912dad90fb0a75717fa",
+        "sha256": "3480fe3fb5511872b9522da4a5296869d14e3d84a9bd970058f5c05439a326c8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.1+1"
+      "version": "5.3.0"
     },
     "geolocator_apple": {
       "dependency": "transitive",
       "description": {
         "name": "geolocator_apple",
-        "sha256": "853803d6bb1713c094e935b4a5ae5f19c0308acf81da13fa9ff84fb4c70c0b73",
+        "sha256": "747c46f878b502c1d794f3766d3ad66483699bd45acc1fff2fc5bcc90fad7868",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.14"
+      "version": "2.5.0"
     },
     "geolocator_linux": {
       "dependency": "transitive",
       "description": {
         "name": "geolocator_linux",
-        "sha256": "3da7420f11c3496511a5bd3c18fd67b88e5659f12e46b7ce00a788f6996e850a",
+        "sha256": "6144ad9e11e45ab64312ef647e9c1c4b44ea3a606cde31b3c3a17e5f49247e34",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.6"
+      "version": "0.3.0"
     },
     "geolocator_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "geolocator_platform_interface",
-        "sha256": "b640b6b687b14c66f51fe1130b1c2e8babbd408e0158052b92006b6675ca77fc",
+        "sha256": "e17486767614611b270fa9939186f112ea427a36ab5e9f7a785063aae38b4d56",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.4.0"
+      "version": "4.5.0"
     },
     "geolocator_web": {
       "dependency": "transitive",
       "description": {
         "name": "geolocator_web",
-        "sha256": "19e485a0f8d6a88abcf9c53cba3a4105e14b7435ed8ac1c108c067b938fe8429",
+        "sha256": "ee19d26b647c244a0b3c8b8c06a152a7f348146578f88f68ec9621bcd8bb2f3a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.4"
+      "version": "4.2.0"
     },
     "geolocator_windows": {
       "dependency": "transitive",
       "description": {
         "name": "geolocator_windows",
-        "sha256": "175435404d20278ffd220de83c2ca293b73db95eafbdc8131fe8609be1421eb6",
+        "sha256": "ab62a5c33644e608e5efebcee1bcd074e05cdfdf016e4cdf96e3f56298356198",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.5"
+      "version": "0.3.0"
     },
     "glob": {
       "dependency": "transitive",
@@ -1090,21 +1091,21 @@
       "dependency": "direct main",
       "description": {
         "name": "go_router",
-        "sha256": "530dcbb298dc7c319aea9e3b7c580a61effb2abee2c93825d2dd8d5af0e230f1",
+        "sha256": "e6a22be350fee0b36b17cbb9f786fec804d314b9187149353877a575ef25ef2c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "18.0.2"
+      "version": "18.2.1"
     },
     "golden_screenshot": {
       "dependency": "direct dev",
       "description": {
         "name": "golden_screenshot",
-        "sha256": "f1e894eb4d4f8c87a65b7d43ee95d84733f9e1e7980e3e0be5c3165b8b030792",
+        "sha256": "305ab1e46c6936302ccff6f17282a70a42975d0ae75751cc87c7b01eb61d266d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "12.1.1"
+      "version": "12.2.0"
     },
     "gsettings": {
       "dependency": "transitive",
@@ -1150,11 +1151,11 @@
       "dependency": "direct main",
       "description": {
         "name": "html",
-        "sha256": "43b67b8f43321ab066817dfac5619596c98bb1b61624e77203bb4351785f9699",
+        "sha256": "14b94413ed6af755e3df5780fb148bb3280e2062fbe68864a9b7ca5f88bc89c8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.15.7"
+      "version": "0.15.8"
     },
     "html_unescape": {
       "dependency": "transitive",
@@ -1170,11 +1171,11 @@
       "dependency": "direct main",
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
@@ -1200,11 +1201,11 @@
       "dependency": "direct main",
       "description": {
         "name": "image",
-        "sha256": "89ed75b2f8231fe676808c5564f9590d728024ded7ac782a7ed8474f1c95b72a",
+        "sha256": "bc13f61f0f5cb77936e78ae5dae3800f442718dac5d2bc4654f03c239230ed0c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.12.0"
+      "version": "4.13.1"
     },
     "image_picker": {
       "dependency": "direct main",
@@ -1332,16 +1333,6 @@
       "source": "hosted",
       "version": "1.0.1"
     },
-    "js": {
-      "dependency": "transitive",
-      "description": {
-        "name": "js",
-        "sha256": "f2c445dce49627136094980615a031419f7f3eb393237e4ecd97ac15dea343f3",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.6.7"
-    },
     "json_annotation": {
       "dependency": "transitive",
       "description": {
@@ -1446,11 +1437,11 @@
       "dependency": "direct main",
       "description": {
         "name": "light_compressor_v2",
-        "sha256": "3f628c420ff5bdb2fa87956bb4cf38c6d0323fad6584cb96ead4fbc651048035",
+        "sha256": "10bdc8f87b6da63dda154ad9d6d40c7a366f770412c859b29ded8c43709c56fc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.9.1"
+      "version": "1.15.0"
     },
     "linkify": {
       "dependency": "transitive",
@@ -1472,25 +1463,45 @@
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
     "livekit_client": {
       "dependency": "direct main",
       "description": {
         "name": "livekit_client",
-        "sha256": "1d2ae53abac63fdf8ac2c3f37529094b920048e5e459f29c1140b885d0cdf325",
+        "sha256": "5b3c3063417bc2bf31dc6f019276a75bc30b9a9b5235bcd5e6b262de4ccdef45",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.13.1"
+      "version": "2.15.0"
+    },
+    "livekit_ffi": {
+      "dependency": "transitive",
+      "description": {
+        "name": "livekit_ffi",
+        "sha256": "7493220fa57b5bbee86084db666b0d90c0f1881b419368d6d5dfbdf4c899a1ec",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.16.0"
     },
     "local_auth": {
       "dependency": "direct main",
       "description": {
         "name": "local_auth",
-        "sha256": "ecf24edf2283c509ecd217e3595f6f71034b68888d28ad1dae6bfa0857b816ac",
+        "sha256": "67a5d55ceb7e344485b47b84bf5404157bcb7b08c11af531e21dbee9b586a846",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.2"
+      "version": "3.0.3"
     },
     "local_auth_android": {
       "dependency": "transitive",
@@ -1556,11 +1567,11 @@
       "dependency": "direct main",
       "description": {
         "name": "lottie",
-        "sha256": "0bd56a8c5c2944386313588408bf93a379e6fca69f736d585c538e35e72ccd5c",
+        "sha256": "3ce005da56c2ce38b97d2fe8ca812627d12aae3d13bb611f735c4a506cdf46b9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.6.1"
+      "version": "3.8.2"
     },
     "managed_configurations": {
       "dependency": "direct main",
@@ -1606,21 +1617,21 @@
       "dependency": "direct main",
       "description": {
         "name": "material_ui",
-        "sha256": "98ab9eda579ecae623e4b376c603035c5def78ce706f735f30bd632af5814695",
+        "sha256": "78e38fa3f51c5210da9f4880a5ced6104286d03bec9852bc36339f204e80c626",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.6.0"
+      "version": "1.14.0"
     },
     "matrix": {
       "dependency": "direct main",
       "description": {
         "name": "matrix",
-        "sha256": "5c7afb10467790769c87285545eb2de79c40696dcc1f4fe515b63c69674671da",
+        "sha256": "c63d3534b5743d3c3203c4984272e205ae46e45c6766f6d845ab1a499dba574c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "14.1.0"
+      "version": "20.0.0"
     },
     "media_kit": {
       "dependency": "transitive",
@@ -1696,11 +1707,11 @@
       "dependency": "direct main",
       "description": {
         "name": "native_imaging",
-        "sha256": "d2be04d39c6533f648831d832199b6d0289df4865655e2fa97bbdef3a38dd66d",
+        "sha256": "2acf1f0bf13ecc6a7cd5bb7c1be3a73f5b456d6c8fb0f964cc6f31cb33d72e47",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.0"
+      "version": "2.0.0"
     },
     "native_toolchain_c": {
       "dependency": "transitive",
@@ -1766,11 +1777,11 @@
       "dependency": "direct main",
       "description": {
         "name": "ogg_caf_converter",
-        "sha256": "3faa20f7ae854d6eda233773756de3eddb6c8d4fdc6d0165da992ded95240818",
+        "sha256": "142b83791747fce8b4d6274400f397509eff20dab05702c6f920b62afdb5403c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.1.4"
+      "version": "0.4.1"
     },
     "package_config": {
       "dependency": "transitive",
@@ -1806,31 +1817,31 @@
       "dependency": "transitive",
       "description": {
         "name": "pana",
-        "sha256": "847ee5df6ac13fdc6c53d641095de1b25886c973d0b0f0469c73521ebe4602fa",
+        "sha256": "0c76e89f3dea0398df0e13d61f733903c864a9f7fac58087d2c1cbfba9950c20",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.23.12"
+      "version": "0.23.19"
     },
     "particles_network": {
       "dependency": "direct main",
       "description": {
         "name": "particles_network",
-        "sha256": "93ccc38327763d13b3a8b93ff9ab8f2fa2518c22efe45ba99ed09eae61f9c3bd",
+        "sha256": "75b72e9ea393a4fa20d8c14677fbb145957f3b2e47513352def0d9afb59ebcfe",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.9.6"
+      "version": "1.9.7"
     },
     "pasteboard": {
       "dependency": "direct main",
       "description": {
         "name": "pasteboard",
-        "sha256": "fedbe8da188d2f713aa8b01260737342e6e1087534a3ab26e1a719f8d3e8f32f",
+        "sha256": "7b1c7ed83b4ff27acced26e96b87c16ac37fb6c57d7886eb3130faccb28b2cc2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.0"
+      "version": "0.6.2"
     },
     "path": {
       "dependency": "direct main",
@@ -2006,11 +2017,11 @@
       "dependency": "direct main",
       "description": {
         "name": "provider",
-        "sha256": "4e82183fa20e5ca25703ead7e05de9e4cceed1fbd1eadc1ac3cb6f565a09f272",
+        "sha256": "5dbf77c164cf7730079b62deafe5b9c7f34a800fa2f6c50e60f4a3e5c0feee92",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.1.5+1"
+      "version": "6.1.6"
     },
     "pub_semver": {
       "dependency": "transitive",
@@ -2066,11 +2077,11 @@
       "dependency": "direct main",
       "description": {
         "name": "qr_code_scanner_plus",
-        "sha256": "166b128820cb6592eacd579a1d6c538aa6d9e8804636b787b694c4e96e6f9812",
+        "sha256": "f5565688d37aac4af50eb8374b3fb3f0866987b982f33bf05fcfe742af849312",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.0"
+      "version": "2.5.0"
     },
     "qr_image": {
       "dependency": "direct main",
@@ -2106,61 +2117,51 @@
       "dependency": "direct main",
       "description": {
         "name": "record",
-        "sha256": "7c4467dec63435c9206db183f8a4672cf8a62f5e5579e45803ceada8330756e7",
+        "sha256": "3bbb68002de8bb2fc7178b6c955254fa882e2fe4c33fa98db4b98dd662d8a1d6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.1.2"
+      "version": "7.2.0"
     },
     "record_android": {
       "dependency": "transitive",
       "description": {
         "name": "record_android",
-        "sha256": "28f1108626a190e249b01ffa9f639070e31e5157474b64a5ae380bf36aec9559",
+        "sha256": "68c8cb40628a460b2a8bdf746697bd798a71cca7b03b8dac20e752d50425900f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.2"
+      "version": "2.3.0"
     },
-    "record_ios": {
+    "record_darwin": {
       "dependency": "transitive",
       "description": {
-        "name": "record_ios",
-        "sha256": "21d189f49a598af4697dac4cc9e48389ac0a1fb3e916622b5504a58d9b96313e",
+        "name": "record_darwin",
+        "sha256": "6ff6477febaa928ae3a294014f1254c766aaf6bb8f288f02cbe7cda1b9e9be87",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.1"
+      "version": "2.0.0"
     },
     "record_linux": {
       "dependency": "transitive",
       "description": {
         "name": "record_linux",
-        "sha256": "b7484fdaf1f6d291543b9cf615e78096662b02df68d7a4728b13f352bde58d27",
+        "sha256": "a2c1680b908c899e8198ad46e553adbfba4d66fe41c1314705cf3afb888f8033",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.1"
-    },
-    "record_macos": {
-      "dependency": "transitive",
-      "description": {
-        "name": "record_macos",
-        "sha256": "ced7495abf3d683e8a7dbe8fc96df8ea5722837a26f922b7cb7c5de11661bb46",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.1.1"
+      "version": "2.2.0"
     },
     "record_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "record_platform_interface",
-        "sha256": "d94b37cadb8fe203e64b0e9893271c0b71b34f2550ee7fb0c6105d650e00c1f5",
+        "sha256": "970b2a2c4ac4dc666adca8a41fefc3c4b0c62ef1dfc3c46ba5400def7155ac1a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.0"
+      "version": "2.2.0"
     },
     "record_use": {
       "dependency": "transitive",
@@ -2176,21 +2177,21 @@
       "dependency": "transitive",
       "description": {
         "name": "record_web",
-        "sha256": "7d75ed681b5bf40c3a9b51b6c105fe53705f752284d859d5f030ab5a2bfd49cf",
+        "sha256": "15852c45e3ac621090d919373faa5400ddffaf28403525359041132526a02b1d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.1"
+      "version": "2.2.0"
     },
     "record_windows": {
       "dependency": "transitive",
       "description": {
         "name": "record_windows",
-        "sha256": "9cedfacee553a02b48977a5e1d74bf08a36cc5647eba56fb83e57da20552f443",
+        "sha256": "c708162ff3195e4b8898242410b66233a5081699f519226c4afe985d1eb877e0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.2"
+      "version": "2.4.0"
     },
     "retry": {
       "dependency": "transitive",
@@ -2296,11 +2297,11 @@
       "dependency": "transitive",
       "description": {
         "name": "sdp_transform",
-        "sha256": "73e412a5279a5c2de74001535208e20fff88f225c9a4571af0f7146202755e45",
+        "sha256": "8bf8144bb612ff308896eb665a5045e2551038ebfbd3bc067969653dce7f1c90",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.2"
+      "version": "0.4.0"
     },
     "share_plus": {
       "dependency": "direct main",
@@ -2492,21 +2493,21 @@
       "dependency": "transitive",
       "description": {
         "name": "sqflite_common",
-        "sha256": "077e38e82c099534146a2fb31b608c2a3a4489a0f21d9af6b2f5c87b566a1ea0",
+        "sha256": "e0911e08f2acf12e55bbb411f8a79c2592fa8d27bbb5cd55163ecd80f7644162",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.13"
+      "version": "2.5.18+1"
     },
     "sqflite_common_ffi": {
       "dependency": "direct main",
       "description": {
         "name": "sqflite_common_ffi",
-        "sha256": "4cb6179390549743fc1a5a2fb8f134e5ad87ce459f6f4e563531487dadd81710",
+        "sha256": "6cab7807a0fc5b254ed294477bed122c726cb006ad80a5f726bc9dda6e4f7d9d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.4"
+      "version": "2.4.8"
     },
     "sqlite3": {
       "dependency": "transitive",
@@ -2522,11 +2523,11 @@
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
@@ -2558,16 +2559,6 @@
       "source": "hosted",
       "version": "0.3.0"
     },
-    "swipe_to_action": {
-      "dependency": "direct main",
-      "description": {
-        "name": "swipe_to_action",
-        "sha256": "05289a2bff6a0227deeff382afa1c46643d1f077e678d78f76440e153ea1ef7d",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.3.0"
-    },
     "sync_http": {
       "dependency": "transitive",
       "description": {
@@ -2579,14 +2570,14 @@
       "version": "0.3.1"
     },
     "synchronized": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "synchronized",
-        "sha256": "93b153dcb6a26dcddee6ca087dd634b53e38c10b5aa163e8e49501a776456153",
+        "sha256": "a77637ebe1460f3b48cac89a790d2eb634f0a8593cab0d3f340c6db174ba9b94",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.1"
+      "version": "3.6.1+1"
     },
     "term_glyph": {
       "dependency": "transitive",
@@ -2602,31 +2593,31 @@
       "dependency": "transitive",
       "description": {
         "name": "test",
-        "sha256": "ca578dc12bb8b2f40b67b7d3bd2fac4f31c01a6ff7130a14e2597b919934507f",
+        "sha256": "de5d145b0afff7921e5e788a880f52d7e5f3ae24068a202f6fd3b58e4ba26323",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.31.1"
+      "version": "1.32.0"
     },
     "test_api": {
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "2a122cbe059f8b610d3a5415f42e255b6c17b1f21eee1d960f31080237fb4f11",
+        "sha256": "0a10344e901e5b2e63819567951cb6a06673ed6b84f40462188ff5a0c41f371f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.12"
+      "version": "0.7.14"
     },
     "test_core": {
       "dependency": "transitive",
       "description": {
         "name": "test_core",
-        "sha256": "d2e98ec12998368dc59ddd47ab709f2cd55acd6b66dc7db764455a44082f4bc5",
+        "sha256": "80f3fb49087454e07e7e07c67578cfdd156c8c3a5227d8b3f47c7b2d019c2e93",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.18"
+      "version": "0.6.20"
     },
     "timezone": {
       "dependency": "transitive",
@@ -2662,11 +2653,11 @@
       "dependency": "direct main",
       "description": {
         "name": "unifiedpush",
-        "sha256": "8ed9767f750a1dc6159a77e2171641d0cb825dc87682d1ce1b8618689b79f58e",
+        "sha256": "2aba2120de8de89e7ffa44242172dce9adae9680d09fdb36fe128a2110e18164",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.2.0"
+      "version": "6.2.1"
     },
     "unifiedpush_android": {
       "dependency": "transitive",
@@ -2852,21 +2843,21 @@
       "dependency": "direct main",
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
-        "sha256": "f36f9f3be64c6198714492bb455c11056e33e2f85d9a0b676a48301e44fdcf47",
+        "sha256": "fa49e1674cb84acb900141714e6c6e1f9ae099827c24d141430ff6819db4e1bc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.2"
+      "version": "2.4.4"
     },
     "video_player": {
       "dependency": "direct main",
@@ -2932,11 +2923,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "vodozemac",
-        "sha256": "efce261575f7de97ebd052b16775cd57f940e8212af47d288050c166b9f9a167",
+        "sha256": "dde988a450050093ad033d8db918f8f1491e8cf54d0ed397f3308ef86096a511",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.8.0"
+      "version": "0.10.0"
     },
     "wakelock_plus": {
       "dependency": "direct main",
@@ -3042,11 +3033,11 @@
       "dependency": "transitive",
       "description": {
         "name": "webrtc_interface",
-        "sha256": "c6f100eac5057d9a817a60473126f9828c796d42884d498af4f339c97b21014f",
+        "sha256": "f2ccdcb0a6f6cce9f202836dd5ddef3fc22b5e8506b25f92bb13c0a72bd16cc7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.5.1"
+      "version": "1.6.0"
     },
     "win32": {
       "dependency": "transitive",
@@ -3082,21 +3073,21 @@
       "dependency": "transitive",
       "description": {
         "name": "window_to_front",
-        "sha256": "14fad8984db4415e2eeb30b04bb77140b180e260d6cb66b26de126a8657a9241",
+        "sha256": "fe896421a872360fe38b40ab3371f94fd7ae24bd0413a0b9bbfd14e27d8cba5a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.4"
+      "version": "1.0.0"
     },
     "windows_file_picker": {
       "dependency": "transitive",
       "description": {
         "name": "windows_file_picker",
-        "sha256": "9f3aa833068b09e380fdc59560ad260a4a14e9397173abb533699f967443602e",
+        "sha256": "b71e85917b0ec2bae23c2c08336c22384590231e6572cc61b6e1060eff66c892",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.2.0"
     },
     "wkt_parser": {
       "dependency": "transitive",
@@ -3151,6 +3142,6 @@
   },
   "sdks": {
     "dart": ">=3.13.0 <4.0.0",
-    "flutter": ">=3.47.0"
+    "flutter": ">=3.50.0"
   }
 }
