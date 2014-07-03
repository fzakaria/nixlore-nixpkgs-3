From: "Vincent Laporte" <vincent.laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Clarifies the license; populates meta.platforms
Date: Thu, 03 Jul 2014 09:26:37 +0000
Message-ID: <3170.patch.e4216eddda21@nixpkgs.nixlore.dev>
In-Reply-To: <3170@nixpkgs.nixlore.dev>
References: <3170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3170/commits/e4216eddda21ecec3f631747c4e2975928a7fd99
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/biniou/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/biniou/default.nix b/pkgs/development/ocaml-modules/biniou/default.nix
index f0a1ee102088..59f30de5e841 100644
--- a/pkgs/development/ocaml-modules/biniou/default.nix
+++ b/pkgs/development/ocaml-modules/biniou/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "A binary data format designed for speed, safety, ease of use and backward compatibility as protocols evolve";
     homepage = "${webpage}";
-    license = "bsd";
+    license = stdenv.lib.licenses.bsd3;
+    platforms = ocaml.meta.platforms;
   };
 }
