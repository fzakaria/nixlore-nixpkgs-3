From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] Parser::MGC:init at 0.16
Date: Tue, 02 Jul 2019 12:42:55 +0000
Message-ID: <64137.patch.7c32d22d0130@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/7c32d22d0130f2783fcb25d4e20ecdf46a8f14a0
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ee8a83b3cb3c..e75d9790f4f8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12339,6 +12339,20 @@ let
       sha256 = "659a2145441ef36d9835decaf83da308fcd03f49138cb3d90928e8bfc9f139d9";
     };
   };
+  
+  ParserMGC = buildPerlPackage rec {
+    name = "Parser-MGC-0.16";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PE/PEVANS/${name}.tar.gz";
+      sha256 = "744461c5f0c838012f3be8c58042a5560921200cc16db0e7d004a7f2b8137b91";
+    };
+    buildInputs = [ ModuleBuild ];
+    propagatedBuildInputs = [ FileSlurpTiny ];
+    meta = {
+      description = "Build simple recursive-descent parsers";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
 
   PathClass = buildPerlModule {
     name = "Path-Class-0.37";
