From: "Markus Wotringer" <markus@wotringer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] CNTLM package update
Date: Sat, 28 Nov 2015 20:21:33 +0000
Message-ID: <11332.patch.f3c1ed92a3f4@nixpkgs.nixlore.dev>
In-Reply-To: <11332@nixpkgs.nixlore.dev>
References: <11332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11332/commits/f3c1ed92a3f4e858f8bc2597b052907921f7537a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cntlm/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/cntlm/default.nix b/pkgs/tools/networking/cntlm/default.nix
index f890bdddb693..8ef5be8db531 100644
--- a/pkgs/tools/networking/cntlm/default.nix
+++ b/pkgs/tools/networking/cntlm/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, which}:
 
 stdenv.mkDerivation {
-  name = "cntlm-0.35.1";
+  name = "cntlm-0.92.3";
 
   src = fetchurl {
-    url = mirror://sourceforge/cntlm/cntlm-0.35.1.tar.gz;
-    sha256 = "7b3fb7184e72cc3f1743bb8e503a5305e96458bc630a7e1ebfc9f3c07ffa6c5e";
+    url = mirror://sourceforge/cntlm/cntlm-0.92.3.tar.gz;
+    sha256 = "1632szz849wasvh5sm6rm1zbvbrkq35k7kcyvx474gyl4h4x2flw";
   };
 
   buildInputs = [ which ];
@@ -16,10 +16,11 @@ stdenv.mkDerivation {
     mkdir -p $out/man/; cp doc/cntlm.1 $out/man/;
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "NTLM/NTLMv2 authenticating HTTP proxy";
     homepage = http://cntlm.sourceforge.net/;
     license = stdenv.lib.licenses.gpl2;
-    maintainers = [ stdenv.lib.maintainers.qknight ];
+    maintainers = [ stdenv.lib.maintainers.qknight stdenv.lib.maintainers.markWot ];
+    platforms = platforms.linux;
   };
 }
