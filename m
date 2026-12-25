From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pflogsumm: 1.1.3 -> 1.3.0
Date: Fri, 25 Dec 2026 19:47:27 +0000
Message-ID: <607355.patch.d81ebbb194f4@nixpkgs.nixlore.dev>
In-Reply-To: <607355@nixpkgs.nixlore.dev>
References: <607355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607355/commits/d81ebbb194f4e1e219be376344bb32329d2fc475
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/pf/pflogsumm/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pf/pflogsumm/package.nix b/pkgs/by-name/pf/pflogsumm/package.nix
index 96168fc3baa1..1cba6ecc1271 100644
--- a/pkgs/by-name/pf/pflogsumm/package.nix
+++ b/pkgs/by-name/pf/pflogsumm/package.nix
@@ -6,18 +6,21 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "pflogsumm";
-  version = "1.1.3";
+  version = "1.3.0";
 
   src = fetchurl {
-    url = "https://jimsun.linxnet.com/downloads/pflogsumm-${version}.tar.gz";
-    sha256 = "0hkim9s5f1yg5sfs5048jydhy3sbxafls496wcjk0cggxb113py4";
+    url = "https://athena.linxnet.com/downloads/pflogsumm-${version}.tar.gz";
+    hash = "sha256-7fVcBNXwnb2qYsz8FaOa7IVrD76LCHEAddbFMMqbQbo=";
   };
 
   outputs = [
     "out"
     "man"
   ];
-  buildInputs = [ perlPackages.DateCalc ];
+  buildInputs = with perlPackages; [
+    ConfigSimple
+    DateCalc
+  ];
 
   preConfigure = ''
     touch Makefile.PL
@@ -26,14 +29,15 @@ perlPackages.buildPerlPackage rec {
 
   installPhase = ''
     mkdir -p "$out/bin"
-    mv "pflogsumm.pl" "$out/bin/pflogsumm"
+    mv "pflogsumm" "$out/bin/pflogsumm"
 
     mkdir -p "$out/share/man/man1"
     mv "pflogsumm.1" "$out/share/man/man1"
   '';
 
   meta = {
-    homepage = "http://jimsun.linxnet.com/postfix_contrib.html";
+    homepage = "https://athena.linxnet.com/postfix_contrib.html";
+    changelog = "https://athena.linxnet.com/downloads/ChangeLog-${version}";
     maintainers = [ lib.maintainers.kamadorueda ];
     description = "Postfix activity overview";
     mainProgram = "pflogsumm";
