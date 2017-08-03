From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgbds: 0.2.4 -> 0.3.2
Date: Thu, 03 Aug 2017 08:31:10 +0000
Message-ID: <27897.patch.5f73db1e76bb@nixpkgs.nixlore.dev>
In-Reply-To: <27897@nixpkgs.nixlore.dev>
References: <27897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27897/commits/5f73db1e76bbc6f04d746f57d37a5d47bf406f83
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rgbds/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/rgbds/default.nix b/pkgs/development/compilers/rgbds/default.nix
index f883500eeb9f..6230dcdb928c 100644
--- a/pkgs/development/compilers/rgbds/default.nix
+++ b/pkgs/development/compilers/rgbds/default.nix
@@ -1,18 +1,20 @@
-{stdenv, fetchFromGitHub, yacc}:
+{stdenv, lib, fetchFromGitHub, yacc, flex, pkgconfig, libpng}:
 
 stdenv.mkDerivation rec {
   name = "rgbds-${version}";
-  version = "0.2.4";
+  version = "0.3.2";
   src = fetchFromGitHub {
     owner = "bentley";
     repo = "rgbds";
     rev = "v${version}";
-    sha256 = "0dwq0p9g1lci8sm12a2rfk0g33z2vr75x78zdf1g84djwbz8ipc6";
+    sha256 = "034l1xqp46h7yjgbvszyky2gmvyy8cq1fcqsnj9c92mbsv81g9qh";
   };
-  nativeBuildInputs = [ yacc ];
+
+  buildInputs = [ libpng ];
+  nativeBuildInputs = [ yacc flex pkgconfig ];
   installFlags = "PREFIX=\${out}";
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     homepage = https://www.anjbe.name/rgbds/;
     description = "An assembler/linker package that produces Game Boy programs";
     license = licenses.free;
