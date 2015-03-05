From: "Daniel Hahler" <git@thequod.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] awesome: 3.5.5 -> 3.5.6
Date: Thu, 05 Mar 2015 23:07:41 +0000
Message-ID: <6686.patch.0f7c125ca4b2@nixpkgs.nixlore.dev>
In-Reply-To: <6686@nixpkgs.nixlore.dev>
References: <6686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6686/commits/0f7c125ca4b208589e620b4a255188cd666a1036
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/awesome/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index 20cd15abf1cb..b51de4a02a9e 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -6,15 +6,15 @@
 , docbook_xsl }:
 
 let
-  version = "3.5.5";
+  version = "3.5.6";
 in with luaPackages;
 
 stdenv.mkDerivation rec {
   name = "awesome-${version}";
- 
+
   src = fetchurl {
     url    = "http://awesome.naquadah.org/download/awesome-${version}.tar.xz";
-    sha256 = "0iwd4pjvq0akm9dbipbl4m4fm24m017l06arasr445v2qkbxnc5z";
+    sha256 = "1ms6a3l1i2jdhzrd1zr25cqckznmb44qgz4n635jam42hzhrvx1p";
   };
 
   meta = with stdenv.lib; {
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ lovek323 ];
     platforms   = platforms.linux;
   };
- 
+
   buildInputs = [
     asciidoc
     cairo
