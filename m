From: "Antono Vasiljev" <self@antono.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix ikarus download url (ikarus-scheme.org is down)
Date: Mon, 25 Jun 2012 12:34:54 +0000
Message-ID: <24.patch.019963b256f6@nixpkgs.nixlore.dev>
In-Reply-To: <24@nixpkgs.nixlore.dev>
References: <24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24/commits/019963b256f6d1983357926fd53d8d39c7374a94
X-GitHub-Login: antono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ikarus/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ikarus/default.nix b/pkgs/development/compilers/ikarus/default.nix
index bf63dfd2082b..4c3845f9ee56 100644
--- a/pkgs/development/compilers/ikarus/default.nix
+++ b/pkgs/development/compilers/ikarus/default.nix
@@ -1,10 +1,11 @@
 { stdenv, fetchurl, gmp }:
 
 stdenv.mkDerivation rec {
-  name = "ikarus-0.0.3";
+  version = "0.0.3";
+  name = "ikarus-${version}";
 
   src = fetchurl {
-    url = "http://ikarus-scheme.org/${name}.tar.gz";
+    url = "http://launchpad.net/ikarus/0.0/${version}/+download/${name}.tar.gz";
     sha256 = "0d4vqwqfnj39l0gar2di021kcf6bfpkc6g40yapkmxm6sxpdcvjv";
   };
 
