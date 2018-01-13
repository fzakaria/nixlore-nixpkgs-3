From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpsbabel: Fix build with qt59
Date: Sat, 13 Jan 2018 19:17:39 +0000
Message-ID: <33836.patch.9d3b947c8671@nixpkgs.nixlore.dev>
In-Reply-To: <33836@nixpkgs.nixlore.dev>
References: <33836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33836/commits/9d3b947c8671e2716e6db9596093b4ef90ab62a9
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gpsbabel/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix             | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/gpsbabel/default.nix b/pkgs/applications/misc/gpsbabel/default.nix
index 0911fbace449..c774dc324938 100644
--- a/pkgs/applications/misc/gpsbabel/default.nix
+++ b/pkgs/applications/misc/gpsbabel/default.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
       url = https://sources.debian.net/data/main/g/gpsbabel/1.5.3-2/debian/patches/use_minizip;
       sha256 = "03fpsmlx1wc48d1j405zkzp8j64hcp0z72islf4mk1immql3ibcr";
     })
+    (fetchpatch {
+      url = https://raw.githubusercontent.com/Homebrew/formula-patches/ca4c4730/gpsbabel/qt5.10.patch;
+      sha256 = "0ydl69bys66qvmb6dqk4ps2ag7gjl131zvb84cff4la334y777iv";
+    })
   ];
 
   buildInputs = [ zlib qtbase which ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4463b5b77d4e..5123809d1021 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15374,7 +15374,7 @@ with pkgs;
 
   gosmore = callPackage ../applications/misc/gosmore { };
 
-  gpsbabel = libsForQt56.callPackage ../applications/misc/gpsbabel {
+  gpsbabel = libsForQt5.callPackage ../applications/misc/gpsbabel {
     inherit (darwin) IOKit;
   };
 
