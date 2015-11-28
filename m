From: "Markus Wotringer" <markus@wotringer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] prettier
Date: Sat, 28 Nov 2015 20:21:34 +0000
Message-ID: <11332.patch.60c8cc52dd9e@nixpkgs.nixlore.dev>
In-Reply-To: <11332@nixpkgs.nixlore.dev>
References: <11332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11332/commits/60c8cc52dd9e0787e9d2c0d41d6275825d601d38
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cntlm/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/cntlm/default.nix b/pkgs/tools/networking/cntlm/default.nix
index 8ef5be8db531..69f65856cbb3 100644
--- a/pkgs/tools/networking/cntlm/default.nix
+++ b/pkgs/tools/networking/cntlm/default.nix
@@ -19,8 +19,12 @@ stdenv.mkDerivation {
   meta = with stdenv.lib; {
     description = "NTLM/NTLMv2 authenticating HTTP proxy";
     homepage = http://cntlm.sourceforge.net/;
-    license = stdenv.lib.licenses.gpl2;
-    maintainers = [ stdenv.lib.maintainers.qknight stdenv.lib.maintainers.markWot ];
+    license = licenses.gpl2;
+    maintainers =
+      [
+        maintainers.qknight
+        maintainers.markWot
+      ];
     platforms = platforms.linux;
   };
 }
