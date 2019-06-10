From: "Linus Heckemann" <steam@bringtnix.sphalerite.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] minecraft-overviewer: 0.13.90 -> 0.14.40
Date: Mon, 10 Jun 2019 13:49:09 +0000
Message-ID: <62949.patch.3376a65f252f@nixpkgs.nixlore.dev>
In-Reply-To: <62949@nixpkgs.nixlore.dev>
References: <62949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62949/commits/3376a65f252f9391c4eaebf5d7d94da15f448467
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-overviewer/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix             | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/minecraft-overviewer/default.nix b/pkgs/games/minecraft-overviewer/default.nix
index 8245c936d583..ace5e557d0c9 100644
--- a/pkgs/games/minecraft-overviewer/default.nix
+++ b/pkgs/games/minecraft-overviewer/default.nix
@@ -2,15 +2,15 @@
 
 buildPythonApplication rec {
   pname = "minecraft-overviewer";
-  version = "0.13.90";
+  version = "0.14.40";
 
   propagatedBuildInputs = [ pillow numpy ];
 
   nativeBuildInputs = [ pkgconfig ];
 
   src = fetchurl {
-    url = "https://overviewer.org/builds/src/131/overviewer-0.13.90.tar.gz";
-    sha256 = "0qlpliby2gypdhn4bfxwdphhjbvabvjy8smhpw24i4zcnqll97ya";
+    url = "https://overviewer.org/builds/src/42/overviewer-${version}.tar.gz";
+    sha256 = "0881sgr1c57jm9hhjzldbzksxmfvvzcl0isz80byyypg4x6rl22w";
   };
 
   patches = [ ./no-chmod.patch ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4f02f821dd8..ed4a5aeb2504 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21615,7 +21615,7 @@ in
     minecraft-server_1_13_2
     minecraft-server_1_12_2;
 
-  minecraft-overviewer = python2Packages.callPackage ../games/minecraft-overviewer { };
+  minecraft-overviewer = python3Packages.callPackage ../games/minecraft-overviewer { };
 
   moon-buggy = callPackage ../games/moon-buggy {};
 
