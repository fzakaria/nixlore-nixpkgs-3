From: =?utf-8?q?Ludvig_B=C3=B6klin?= <ludvig.boklin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot: 2.1.4 -> 3.0
Date: Tue, 30 Jan 2018 13:56:14 +0000
Message-ID: <34421.patch.173844a031f8@nixpkgs.nixlore.dev>
In-Reply-To: <34421@nixpkgs.nixlore.dev>
References: <34421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34421/commits/173844a031f8e565cfebe5023cc7d4c84b963c45
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index 54e0c53d692c..fa5c0d11700e 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   name    = "godot-${version}";
-  version = "2.1.4";
+  version = "3.0";
 
   src = fetchFromGitHub {
     owner  = "godotengine";
     repo   = "godot";
     rev    = "${version}-stable";
-    sha256 = "0d2zczn5k7296sky5gllq55cxd586nx134y2iwjpkqqjr62g0h48";
+    sha256 = "1pgs2hghjhs3vkgxsi50i5myr7yac3jhpk4vi4bcra1cvdmkgr39";
   };
 
   nativeBuildInputs = [ pkgconfig ];
@@ -24,7 +24,8 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   buildPhase = ''
-    scons platform=x11 prefix=$out -j $NIX_BUILD_CORES
+    # Disable touch because it's complaining about missing Xge.h during compilation.
+    scons platform=x11 touch=false prefix=$out -j $NIX_BUILD_CORES
   '';
 
   installPhase = ''
