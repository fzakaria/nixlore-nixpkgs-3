From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] Apply suggestions from code review
Date: Sat, 17 Nov 2018 16:43:53 +0000
Message-ID: <50513.patch.e5df59548e39@nixpkgs.nixlore.dev>
In-Reply-To: <50513@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513/commits/e5df59548e391593da35c49115840e3312bf4e2e
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: chessai <chessai@users.noreply.github.com>
---
 pkgs/tools/networking/openconnect_pa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openconnect_pa/default.nix b/pkgs/tools/networking/openconnect_pa/default.nix
index 86e5c0aeb8b2..c85ff4e82617 100644
--- a/pkgs/tools/networking/openconnect_pa/default.nix
+++ b/pkgs/tools/networking/openconnect_pa/default.nix
@@ -36,10 +36,10 @@ in stdenv.mkDerivation {
   nativeBuildInputs = [ pkgconfig autoreconfHook ];
   propagatedBuildInputs = [ vpnc openssl gnutls gmp libxml2 stoken zlib ];
   
-  meta = {
+  meta = with stdenv.lib; {
     description = "OpenConnect client extended to support Palo Alto Networks' GlobalProtect VPN";
     homepage = https://github.com/dlenski/openconnect/;
-    license = stdenv.lib.licenses.lgpl21;
+    license = licenses.lgpl21;
     maintainers = with stdenv.lib.maintainers; [ chessai ];
     platforms = stdenv.lib.platforms.linux;
   };
