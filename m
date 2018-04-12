From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/83] bossa: use wxGTK_3
Date: Thu, 12 Apr 2018 15:56:27 +0000
Message-ID: <38858.patch.f1162c9c7c13@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/f1162c9c7c134912b92f9f71511b83008e32998a
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/bossa/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix               | 4 +---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/misc/bossa/default.nix b/pkgs/development/tools/misc/bossa/default.nix
index bb81a461188a..53bb32e4dbce 100644
--- a/pkgs/development/tools/misc/bossa/default.nix
+++ b/pkgs/development/tools/misc/bossa/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, wxGTK, libX11, readline }:
+{ stdenv, fetchgit, wxGTK_3, libX11, readline }:
 
 let
   # BOSSA needs a "bin2c" program to embed images.
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   patches = [ ./bossa-no-applet-build.patch ];
 
   nativeBuildInputs = [ bin2c ];
-  buildInputs = [ wxGTK libX11 readline ];
+  buildInputs = [ wxGTK_3 libX11 readline ];
 
   # Explicitly specify targets so they don't get stripped.
   makeFlags = [ "bin/bossac" "bin/bossash" "bin/bossa" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d9092af6342..7d57b2b9a491 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7626,9 +7626,7 @@ with pkgs;
 
   bloaty = callPackage ../development/tools/bloaty { };
 
-  bossa = callPackage ../development/tools/misc/bossa {
-    wxGTK = wxGTK30;
-  };
+  bossa = callPackage ../development/tools/misc/bossa { };
 
   buck = callPackage ../development/tools/build-managers/buck { };
 
