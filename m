From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] Path::Iterator::Rule:init at 1.014
Date: Tue, 02 Jul 2019 12:42:56 +0000
Message-ID: <64137.patch.b631aa09f212@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/b631aa09f212d6799b80d481dbd3702139e2a0ac
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e75d9790f4f8..dd97951ddc8e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12365,6 +12365,21 @@ let
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
+  
+  PathIteratorRule = buildPerlPackage rec {
+    name = "Path-Iterator-Rule-1.014";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/${name}.tar.gz";
+      sha256 = "3f7401d8bed43fc9303409ef6d9f34b85a203de6944050bbeb95855d3298b1a6";
+    };
+    buildInputs = [ Filepushd PathTiny TestDeep TestFilename ];
+    propagatedBuildInputs = [ NumberCompare TextGlob TryTiny self."if" ];
+    meta = {
+      homepage = https://github.com/dagolden/Path-Iterator-Rule;
+      description = "Iterative, recursive file finder";
+      license = stdenv.lib.licenses.asl20;
+    };
+  };
 
   PathTiny = buildPerlPackage {
     name = "Path-Tiny-0.108";
