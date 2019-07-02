From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] MooX::Aliases:init at 0.001006
Date: Tue, 02 Jul 2019 12:42:54 +0000
Message-ID: <64137.patch.3bf6fe951236@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/3bf6fe951236084572332f67cae07a288b847301
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 576980c89b5f..ee8a83b3cb3c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10407,6 +10407,20 @@ let
       maintainers = [ maintainers.eelco ];
     };
   };
+  
+  MooXAliases = buildPerlPackage rec {
+    name = "MooX-Aliases-0.001006";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/H/HA/HAARG/${name}.tar.gz";
+      sha256 = "016031278cac61263d01952dfe5bfb5f3b46b4b842b2fffa9f2c9b88aac63867";
+    };
+    buildInputs = [ TestFatal ];
+    propagatedBuildInputs = [ ClassMethodModifiers Moo strictures ];
+    meta = {
+      description = "Easy aliasing of methods and attributes in Moo";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
 
   MooXHandlesVia = buildPerlPackage rec {
     name = "MooX-HandlesVia-0.001008";
