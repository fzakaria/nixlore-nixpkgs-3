From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-auth: 4.4.26 -> 4.4.27
Date: Sat, 19 Dec 2026 14:22:52 +0000
Message-ID: <604681.patch.9f25f6cf048f@nixpkgs.nixlore.dev>
In-Reply-To: <604681@nixpkgs.nixlore.dev>
References: <604681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604681/commits/9f25f6cf048f1a5bd8cb22beb8e5edc4c515d209
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ente/ente/releases/tag/auth-v4.4.27
---
 pkgs/by-name/en/ente-auth/git-hashes.json   |   7 +-
 pkgs/by-name/en/ente-auth/package.nix       |   4 +-
 pkgs/by-name/en/ente-auth/pubspec.lock.json | 162 ++++++--------------
 3 files changed, 48 insertions(+), 125 deletions(-)

diff --git a/pkgs/by-name/en/ente-auth/git-hashes.json b/pkgs/by-name/en/ente-auth/git-hashes.json
index 8e72acf64fc3..e011632b883a 100644
--- a/pkgs/by-name/en/ente-auth/git-hashes.json
+++ b/pkgs/by-name/en/ente-auth/git-hashes.json
@@ -1,11 +1,8 @@
 {
   "computer": "sha256-UkoNcZOsrKiw52zUUjTAZZLyf7w9jInOK8aqZK2ikUo=",
-  "ente_crypto_dart": "sha256-thlqvz5objVPU0Tp5burRV7ZuXgq8Mya5Fpq0A3Hi+U=",
-  "ffmpeg_kit_flutter": "sha256-sryZ9TlUIhNqctXdd9XQcKcol55cTpF37GN6/idCOQQ=",
-  "ffmpeg_kit_flutter_platform_interface": "sha256-sryZ9TlUIhNqctXdd9XQcKcol55cTpF37GN6/idCOQQ=",
+  "ente_crypto_dart": "sha256-5APTyFxuOs0GC2ltyfRAzIFW/kp5GtWEuSKbrBASGJ4=",
   "flutter_cache_manager": "sha256-4sMjeSMOsEicIVLdY+evnl0HbvMcm4PLG8JL4e4yxBE=",
-  "flutter_sodium": "sha256-9pUdU+LQLFk1r3KZN/01LwaW/RHiq79Xp5NiYrauufs=",
-  "mobile_ocr": "sha256-EN0d4ra9h5OQVRM9ob05wYG40tDkjfYZOqzBLwT1lNE=",
+  "flutter_sodium": "sha256-mpbFMRyrTEdlvCh5/aTOlKzMX+xOFBZl37q5iK7Janw=",
   "motionphoto": "sha256-uIL8M/xvEVCb5hCfdHpjjEcZL9M8Ogmzy+ri3x2fikM=",
   "move_to_background": "sha256-cLH3vUrPmEtYKlfn2hi6Wl4JQG4dt9aEyTmVCj7zBe0=",
   "pretty_qr_code": "sha256-JaPsH157Sb4z9QR5kDxoh7BwOjG+nNvp3tVzHT/QTno=",
diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index b7bdb7dec958..478fc75f7eaf 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -17,14 +17,14 @@ let
 in
 flutter347.buildFlutterApplication (finalAttrs: {
   pname = "ente-auth";
-  version = "4.4.26";
+  version = "4.4.27";
 
   src = fetchFromGitHub {
     owner = "ente";
     repo = "ente";
     sparseCheckout = [ "mobile" ];
     tag = "auth-v${finalAttrs.version}";
-    hash = "sha256-gxiOXkjKL7LpOH+p+ZXPCW0931VcykdNX/0mrAkY+OU=";
+    hash = "sha256-zU5kLCvjNMmLqn9rdVvxx4NOkHZ42mSI6L7U/0TUMFI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/mobile";
diff --git a/pkgs/by-name/en/ente-auth/pubspec.lock.json b/pkgs/by-name/en/ente-auth/pubspec.lock.json
index e43c6b649ea6..39484bb40657 100644
--- a/pkgs/by-name/en/ente-auth/pubspec.lock.json
+++ b/pkgs/by-name/en/ente-auth/pubspec.lock.json
@@ -14,11 +14,11 @@
       "dependency": "transitive",
       "description": {
         "name": "_flutterfire_internals",
-        "sha256": "a5788040810bd84400bc209913fbc40f388cded7cdf95ee2f5d2bff7e38d5241",
+        "sha256": "a954052ffb2829f1f2cd16900658724952f7f48d053941a5c78dd12c19d7b9b9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.58"
+      "version": "1.3.78"
     },
     "adaptive_theme": {
       "dependency": "transitive",
@@ -294,41 +294,41 @@
       "dependency": "transitive",
       "description": {
         "name": "camera",
-        "sha256": "87a27e0553e3432119c1c2f6e4b9a1bbf7d2c660552b910bfa59185a9facd632",
+        "sha256": "3f30ca0ff376f91534f23afa2a7aea06ebb6c889fd9e260642437b37e3d9f753",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.11.2+1"
+      "version": "0.12.1"
     },
     "camera_android_camerax": {
       "dependency": "transitive",
       "description": {
         "name": "camera_android_camerax",
-        "sha256": "8516fe308bc341a5067fb1a48edff0ddfa57c0d3cdcc9dbe7ceca3ba119e2577",
+        "sha256": "47645ffd20c597cb0edab4de20f3c89447b7eca90425ee13683b746275b18e2b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.30"
+      "version": "0.7.5+1"
     },
     "camera_avfoundation": {
       "dependency": "transitive",
       "description": {
         "name": "camera_avfoundation",
-        "sha256": "11b4aee2f5e5e038982e152b4a342c749b414aa27857899d20f4323e94cb5f0b",
+        "sha256": "e409a731fad3fca10daa9567cf981720398659e6390f871a4e0f576058ff8940",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.23+2"
+      "version": "0.10.3+1"
     },
     "camera_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "camera_platform_interface",
-        "sha256": "7ac852d77699acee79f0d438b793feee26721841e50973576419ff5c6d95e9b7",
+        "sha256": "9365babc7488a9e93d0ed6dcccd917619fb12ea6f9e601519e1191d4890ee2fe",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.13.0"
+      "version": "2.14.0"
     },
     "camera_web": {
       "dependency": "transitive",
@@ -370,16 +370,6 @@
       "source": "hosted",
       "version": "2.0.4"
     },
-    "chewie": {
-      "dependency": "transitive",
-      "description": {
-        "name": "chewie",
-        "sha256": "44bcfc5f0dfd1de290c87c9d86a61308b3282a70b63435d5557cfd60f54a69ca",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.13.0"
-    },
     "cli_config": {
       "dependency": "transitive",
       "description": {
@@ -655,11 +645,11 @@
       "dependency": "transitive",
       "description": {
         "name": "dio_http2_adapter",
-        "sha256": "c56522c50bb3bab7e3ca77c153b0f03ae672a87d8c32e46be8f2868693ec9f0a",
+        "sha256": "c48daafd9cded83368ba0b7d731db6bc9d0413fe21727abf1575780b7c8a74a1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.7.1"
+      "version": "2.8.0"
     },
     "dio_web_adapter": {
       "dependency": "transitive",
@@ -721,12 +711,21 @@
       "source": "hosted",
       "version": "5.0.3"
     },
+    "ente_auth_frb": {
+      "dependency": "transitive",
+      "description": {
+        "path": "apps/auth/rust_builder",
+        "relative": true
+      },
+      "source": "path",
+      "version": "0.0.1"
+    },
     "ente_crypto_dart": {
       "dependency": "transitive",
       "description": {
         "path": ".",
-        "ref": "981a9e0f4a227023991af3332ef0e6ab6d14a1c2",
-        "resolved-ref": "981a9e0f4a227023991af3332ef0e6ab6d14a1c2",
+        "ref": "b3f17aac6973b630aff663e4d9f7c6ee92334a62",
+        "resolved-ref": "b3f17aac6973b630aff663e4d9f7c6ee92334a62",
         "url": "https://github.com/ente/ente_crypto_dart.git"
       },
       "source": "git",
@@ -850,28 +849,6 @@
       "source": "hosted",
       "version": "2.2.0"
     },
-    "ffmpeg_kit_flutter": {
-      "dependency": "transitive",
-      "description": {
-        "path": "flutter/flutter",
-        "ref": "15afc08775a75fe9c12de3366fa99e39bf171ccc",
-        "resolved-ref": "15afc08775a75fe9c12de3366fa99e39bf171ccc",
-        "url": "https://github.com/ente/ffmpeg-kit"
-      },
-      "source": "git",
-      "version": "6.0.3"
-    },
-    "ffmpeg_kit_flutter_platform_interface": {
-      "dependency": "transitive",
-      "description": {
-        "path": "flutter/flutter_platform_interface",
-        "ref": "15afc08775a75fe9c12de3366fa99e39bf171ccc",
-        "resolved-ref": "15afc08775a75fe9c12de3366fa99e39bf171ccc",
-        "url": "https://github.com/ente/ffmpeg-kit"
-      },
-      "source": "git",
-      "version": "0.2.1"
-    },
     "figma_squircle": {
       "dependency": "transitive",
       "description": {
@@ -916,61 +893,61 @@
       "dependency": "transitive",
       "description": {
         "name": "firebase_core",
-        "sha256": "c6e8a6bf883d8ddd0dec39be90872daca65beaa6f4cff0051ed3b16c56b82e9f",
+        "sha256": "7d4306a9ac6eaed45df40c63f81275bf46dc65083947b8c1665c8d7c04a74743",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.15.1"
+      "version": "5.0.0"
     },
     "firebase_core_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "firebase_core_platform_interface",
-        "sha256": "0ecda14c1bfc9ed8cac303dd0f8d04a320811b479362a9a4efb14fd331a473ce",
+        "sha256": "9bfbc85faca09346471ac56fbcee00757ebcfd85887c6f602764eff0001902d8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.0.3"
+      "version": "8.1.1"
     },
     "firebase_core_web": {
       "dependency": "transitive",
       "description": {
         "name": "firebase_core_web",
-        "sha256": "0ed0dc292e8f9ac50992e2394e9d336a0275b6ae400d64163fdf0a8a8b556c37",
+        "sha256": "d5bf0dcaae08e6aa34e95e416a69998b0570951d3619c5c898f435d6b83304b4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.24.1"
+      "version": "4.0.0"
     },
     "firebase_messaging": {
       "dependency": "transitive",
       "description": {
         "name": "firebase_messaging",
-        "sha256": "0f3363f97672eb9f65609fa00ed2f62cc8ec93e7e2d4def99726f9165d3d8a73",
+        "sha256": "0d58c6508c66a94370e7fac1cd3940ce2ad1728260c410fd67f92ca1fa1cca96",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "15.2.9"
+      "version": "17.0.0"
     },
     "firebase_messaging_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "firebase_messaging_platform_interface",
-        "sha256": "7a05ef119a14c5f6a9440d1e0223bcba20c8daf555450e119c4c477bf2c3baa9",
+        "sha256": "9a79d553b26e973a2161b2a5a54907501e8ee7a43da71071cd4e90e2d45fa732",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.6.9"
+      "version": "4.11.0"
     },
     "firebase_messaging_web": {
       "dependency": "transitive",
       "description": {
         "name": "firebase_messaging_web",
-        "sha256": "a4547f76da2a905190f899eb4d0150e1d0fd52206fce469d9f05ae15bb68b2c5",
+        "sha256": "5fd41f7174eb47617c5820974e0db8b7b624e964e2dda620193345ae33e649a8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.10.9"
+      "version": "4.3.0"
     },
     "fixnum": {
       "dependency": "transitive",
@@ -1285,11 +1262,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_rust_bridge",
-        "sha256": "e87d6b9ee934dcd24a128ccb2bd91905d2d5fe5c06245d6a8f5477d4907a437a",
+        "sha256": "ec69331e2335ab4d456c0a9fc700892c2c85b72b9c0cb39df3ecfe8833d5d5c8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.12.0"
+      "version": "2.13.0"
     },
     "flutter_secure_storage": {
       "dependency": "transitive",
@@ -1365,8 +1342,8 @@
       "dependency": "transitive",
       "description": {
         "path": ".",
-        "ref": "a05d5b1bfdce64a387f8f5970160b22ce7b88282",
-        "resolved-ref": "a05d5b1bfdce64a387f8f5970160b22ce7b88282",
+        "ref": "88b8b971521d4423eaa9b467d4b2baa4fd5e0962",
+        "resolved-ref": "88b8b971521d4423eaa9b467d4b2baa4fd5e0962",
         "url": "https://github.com/ente/flutter_sodium"
       },
       "source": "git",
@@ -2136,17 +2113,6 @@
       "source": "hosted",
       "version": "13.12.6"
     },
-    "mobile_ocr": {
-      "dependency": "transitive",
-      "description": {
-        "path": ".",
-        "ref": "0c68f88f20607cfcb10286422860350ccb024acd",
-        "resolved-ref": "0c68f88f20607cfcb10286422860350ccb024acd",
-        "url": "https://github.com/ente/mobile_ocr"
-      },
-      "source": "git",
-      "version": "1.0.0"
-    },
     "mockito": {
       "dependency": "transitive",
       "description": {
@@ -2249,16 +2215,6 @@
       "source": "hosted",
       "version": "4.0.1"
     },
-    "nested": {
-      "dependency": "transitive",
-      "description": {
-        "name": "nested",
-        "sha256": "03bac4c528c64c95c722ec99280375a6f2fc708eec17c7b3f07253b626cd2a20",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.0.0"
-    },
     "nm": {
       "dependency": "transitive",
       "description": {
@@ -2674,11 +2630,11 @@
       "dependency": "transitive",
       "description": {
         "name": "pro_image_editor",
-        "sha256": "d0cc9516c52e775de4b02ece96f69dd9c5eebf1f9c3060ecec9a58042038f786",
+        "sha256": "5db82a3570b8c56e13fe87041ca17aedc1a64e855e1f6c3c698456fd5c6b1082",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.23.0"
+      "version": "13.3.1"
     },
     "process": {
       "dependency": "transitive",
@@ -2710,16 +2666,6 @@
       "source": "hosted",
       "version": "4.2.0"
     },
-    "provider": {
-      "dependency": "transitive",
-      "description": {
-        "name": "provider",
-        "sha256": "4e82183fa20e5ca25703ead7e05de9e4cceed1fbd1eadc1ac3cb6f565a09f272",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "6.1.5+1"
-    },
     "pub_semver": {
       "dependency": "transitive",
       "description": {
@@ -2965,11 +2911,11 @@
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences",
-        "sha256": "6e8bf70b7fef813df4e9a36f658ac46d107db4b4cfe1048b477d4e453a8159f5",
+        "sha256": "2939ae520c9024cb197fc20dee269cd8cdbf564c8b5746374ec6cacdc5169e64",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.3"
+      "version": "2.5.4"
     },
     "shared_preferences_android": {
       "dependency": "transitive",
@@ -3768,26 +3714,6 @@
       "source": "hosted",
       "version": "1.2.1"
     },
-    "wechat_assets_picker": {
-      "dependency": "transitive",
-      "description": {
-        "name": "wechat_assets_picker",
-        "sha256": "c307e50394c1e6dfcd5c4701e84efb549fce71444fedcf2e671c50d809b3e2a1",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "9.8.0"
-    },
-    "wechat_picker_library": {
-      "dependency": "transitive",
-      "description": {
-        "name": "wechat_picker_library",
-        "sha256": "5cb61b9aa935b60da5b043f8446fbb9c5077419f20ccc4856bf444aec4f44bc1",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.0.7"
-    },
     "widgets_to_image": {
       "dependency": "transitive",
       "description": {
@@ -3930,7 +3856,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.11.0-0 <4.0.0",
+    "dart": ">=3.12.0 <4.0.0",
     "flutter": ">=3.44.0"
   }
 }
