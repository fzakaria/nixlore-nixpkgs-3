From: "Martin Honermeyer" <maze@strahlungsfrei.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal: 0.32.1 -> 0.33.0
Date: Sat, 07 Mar 2020 01:38:20 +0000
Message-ID: <81946.patch.b63a6ef0b633@nixpkgs.nixlore.dev>
In-Reply-To: <81946@nixpkgs.nixlore.dev>
References: <81946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81946/commits/b63a6ef0b633be9dfcafa0ae79069ae8d2e2e5ae
X-GitHub-Login: djmaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 89dbda4e2a9a..4bee84711e18 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -214,6 +214,15 @@ in rec {
     };
   };
 
+  binaryCrystal_0_32 = genericBinary {
+    version = "0.32.1";
+    sha256s = {
+      x86_64-linux  = "1mwpr87ix14vsdlswy3qjgc4pn9k5585wp3wyypbclz42f4gsc8c";
+      i686-linux    = "17zfvvrzcd0hrxj3pcir3gwl95gazg7a49hk1kf88dhk0cj0hmis";
+      x86_64-darwin = "155wf1rnc5kh3y6gn5pjh185p3nvq50lfill1b714sm3kmqfh099";
+    };
+  };
+
   crystal_0_27 = generic {
     version = "0.27.2";
     sha256  = "0vxqnpqi85yh0167nrkbksxsni476iwbh6y3znbvbjbbfhsi3nsj";
@@ -248,7 +257,13 @@ in rec {
     binary = binaryCrystal_0_31;
   };
 
-  crystal = crystal_0_32;
+  crystal_0_33 = generic {
+    version = "0.33.0";
+    sha256  = "1zg0qixcws81s083wrh54hp83ng2pa8iyyafaha55mzrh8293jbi";
+    binary = binaryCrystal_0_32;
+  };
+
+  crystal = crystal_0_33;
 
   crystal2nix = callPackage ./crystal2nix.nix {};
 }
