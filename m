From: "Tuomas Tynkkynen" <tuomas.tynkkynen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crackxls: Fix build
Date: Sat, 27 Jun 2015 20:39:20 +0000
Message-ID: <8530.patch.6679ff83f7e2@nixpkgs.nixlore.dev>
In-Reply-To: <8530@nixpkgs.nixlore.dev>
References: <8530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8530/commits/6679ff83f7e2eec279cc45cefd695bbb8e299e0d
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$out doesn't exist by default, so need to use 'mkdir -p'. More #7524.

While at it, patch out some evil optimization flags.
---
 pkgs/tools/security/crackxls/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/crackxls/default.nix b/pkgs/tools/security/crackxls/default.nix
index 37e3e048a767..60f3872a8d63 100644
--- a/pkgs/tools/security/crackxls/default.nix
+++ b/pkgs/tools/security/crackxls/default.nix
@@ -13,9 +13,15 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ pkgconfig autoconf automake openssl libgsf gmp ];
 
+  patchPhase =
+  ''
+    substituteInPlace Makefile.in --replace '-march=native' ""
+    substituteInPlace Makefile.in --replace '-mtune=native' ""
+  '';
+
   installPhase =
   ''
-    mkdir $out/bin
+    mkdir -p $out/bin
     cp crackxls2003 $out/bin/
   '';
 
