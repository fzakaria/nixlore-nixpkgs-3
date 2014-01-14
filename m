From: "Marco Maggesi" <maggesi@math.unifi.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] PolyML expression: Factorize version number in a separate variable
Date: Tue, 14 Jan 2014 14:10:33 +0000
Message-ID: <1521.patch.e9e2e8ace6f0@nixpkgs.nixlore.dev>
In-Reply-To: <1521@nixpkgs.nixlore.dev>
References: <1521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1521/commits/e9e2e8ace6f053137f88c4609aebe6b1969e0947
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/polyml/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
index b243b7e7a396..9c0af4ec9ab3 100644
--- a/pkgs/development/compilers/polyml/default.nix
+++ b/pkgs/development/compilers/polyml/default.nix
@@ -1,10 +1,14 @@
 {stdenv, fetchurl}:
 
+let
+  version = "5.5.1";
+in
+
 stdenv.mkDerivation {
-  name = "polyml-5.5.1";
+  name = "polyml-${version}";
 
   src = fetchurl {
-    url = "mirror://sourceforge/polyml/polyml.5.5.1.tar.gz";
+    url = "mirror://sourceforge/polyml/polyml.${version}.tar.gz";
     sha256 = "16i0ir5mydl7381aijihkll19khp3z8dq0g2ja6k0pcbpkd0k06g";
   };
 
