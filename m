From: "Fernando J Pando" <fernando.pando@stelligent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] httperf: 0.9.1 default-build-phase
Date: Wed, 25 Jul 2018 16:06:28 +0000
Message-ID: <44095.patch.78a75cc0b07f@nixpkgs.nixlore.dev>
In-Reply-To: <44095@nixpkgs.nixlore.dev>
References: <44095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44095/commits/78a75cc0b07fd68069dd9d078e2c2f068ff99928
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/httperf/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/httperf/default.nix b/pkgs/tools/networking/httperf/default.nix
index 0565340fae34..e2e085c678cf 100644
--- a/pkgs/tools/networking/httperf/default.nix
+++ b/pkgs/tools/networking/httperf/default.nix
@@ -17,18 +17,14 @@ stdenv.mkDerivation rec {
 
   configurePhase = ''
     autoreconf -i
-  '';
-
-  buildPhase = ''
-    mkdir build
+    mkdir -pv build
     cd build
     ../configure
-    make
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
-    mv src/httperf $out/bin
+    mkdir -vp $out/bin
+    mv -v src/httperf $out/bin
   '';
 
   meta = with stdenv.lib; {
