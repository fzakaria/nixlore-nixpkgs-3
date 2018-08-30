From: "Matthew Pickering" <matthewtpickering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xeji's suggestions
Date: Thu, 30 Aug 2018 11:39:02 +0000
Message-ID: <45778.patch.1177d9f49925@nixpkgs.nixlore.dev>
In-Reply-To: <45778@nixpkgs.nixlore.dev>
References: <45778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45778/commits/1177d9f49925afdf0f069523810cdcd648218c27
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kythe/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/kythe/default.nix b/pkgs/development/tools/kythe/default.nix
index 93836271cc8b..5aae1d4f3bef 100644
--- a/pkgs/development/tools/kythe/default.nix
+++ b/pkgs/development/tools/kythe/default.nix
@@ -14,11 +14,7 @@ stdenv.mkDerivation rec {
 
   doCheck = false;
 
-  buildPhase = ''
-  '';
-
-  testPhase = ''
-  '';
+  dontBuild = true;
 
   installPhase = ''
     cd tools
@@ -34,7 +30,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "kythe";
+    description = "A pluggable, (mostly) language-agnostic ecosystem for building tools that work with code.";
     longDescription = ''
     The Kythe project was founded to provide and support tools and standards
       that encourage interoperability among programs that manipulate source
@@ -46,5 +42,6 @@ stdenv.mkDerivation rec {
     homepage = https://kythe.io/;
     license = licenses.asl20;
     platforms = platforms.linux;
+    maintainers = [ maintainers.mpickering ];
   };
 }
