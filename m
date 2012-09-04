From: "Marco Maggesi" <maggesi@math.unifi.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Upgrade Isabelle proof assistant to version 2012
Date: Tue, 04 Sep 2012 12:50:51 +0000
Message-ID: <122.patch.286d068b37be@nixpkgs.nixlore.dev>
In-Reply-To: <122@nixpkgs.nixlore.dev>
References: <122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122/commits/286d068b37be4f76d546328b7fedf4f3d82acbc5
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/isabelle/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
index 4a268cac6455..bbc868910f57 100644
--- a/pkgs/applications/science/logic/isabelle/default.nix
+++ b/pkgs/applications/science/logic/isabelle/default.nix
@@ -2,9 +2,7 @@
 # nettools needed for hostname
 
 let
-  pname = "Isabelle";
-  version = "2011";
-  name = "${pname}${version}";
+  name = "Isabelle2012";
   theories = ["HOL" "FOL" "ZF"];
 in
 
@@ -12,8 +10,8 @@ stdenv.mkDerivation {
   inherit name theories;
 
   src = fetchurl {
-    url = http://isabelle.in.tum.de/website-Isabelle2011/dist/Isabelle2011.tar.gz;
-    sha256 = "ea85eb2a859891be387f020b2e45f8c9a0bd1d8bbc3902f28a429e9c61cb0b6a";
+    url = http://www.cl.cam.ac.uk/research/hvg/isabelle/dist/Isabelle2012.tar.gz;
+    sha256 = "1w2k5cg0d9hyigax0hwp6d84jnylb13ysk4x5kwl2412xryravxq";
   };
 
   buildInputs = [ perl polyml nettools ];
