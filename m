From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg_{4,6,7,8,9,}{,-headless,-full}: fix compat with vulkan-headers 1.4.370
Date: Sat, 26 Dec 2026 01:29:21 +0000
Message-ID: <607467.patch.81b72d52b429@nixpkgs.nixlore.dev>
In-Reply-To: <607467@nixpkgs.nixlore.dev>
References: <607467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607467/commits/81b72d52b429e602583c6f41f1ea70a284006094
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 35 ++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 8f26712479ea..54341206e90c 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -498,7 +498,40 @@ stdenv.mkDerivation (
           url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/c54710db21c1827dbc3e47658a562525af0fe528";
           hash = "sha256-ENpPDEHtl3kj/UF52hfV+LwvO7CUaK8UvTy+OAYlWFw=";
         })
-      ];
+      ]
+      # Backported upstream, but not yet included in the packaged releases.
+      ++ optionals (lib.versionAtLeast version "6.1" && lib.versionOlder version "6.1.8") [
+        (fetchpatch2 {
+          name = "vulkan-headers-1.4.370-compat.patch";
+          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/fe5f59195d1b8f1293ffeaaea0a49a243e024f09";
+          hash = "sha256-ABiR5nddpcBEnzc0x7rCw1CtgZ+YZm0LL0vG8m6a1fg=";
+        })
+      ]
+      ++ optionals (lib.versionAtLeast version "7.1" && lib.versionOlder version "7.1.7") [
+        (fetchpatch2 {
+          name = "vulkan-headers-1.4.370-compat.patch";
+          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/01ca66321fb97f246cfbd27633a121e442704262";
+          hash = "sha256-KPgNwSHfVcR9snv5F4m3Z/q3t2tpynS/SfcJeW+HtE4=";
+        })
+        (fetchpatch2 {
+          name = "ffplay-vulkan-headers-1.4.370-compat.patch";
+          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/186ab6ca57c2c0cde23160e25fe0abcd7b61e190";
+          hash = "sha256-bfvm5fBK6dUjJKL8RdBJu5oj+svFNHSr2BI+qmVVCLQ=";
+        })
+      ]
+      ++
+        optionals
+          (
+            (lib.versionAtLeast version "8.1" && lib.versionOlder version "8.1.5")
+            || (lib.versionAtLeast version "9.1" && lib.versionOlder version "9.1.1")
+          )
+          [
+            (fetchpatch2 {
+              name = "vulkan-headers-1.4.370-compat.patch";
+              url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/8538c65284488a4d6fb16e1a2f1624269b98e7bc";
+              hash = "sha256-v7WacxSZ09WGyXi2rJ38pUkjPPsGYU1hygu/JVVgWkc=";
+            })
+          ];
 
     configurePlatforms = [ ];
     setOutputFlags = false; # Only accepts some of them
