From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc5: add libgccjit language
Date: Tue, 23 Feb 2016 22:27:19 +0000
Message-ID: <13400.patch.da6f4f0d0b27@nixpkgs.nixlore.dev>
In-Reply-To: <13400@nixpkgs.nixlore.dev>
References: <13400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13400/commits/da6f4f0d0b27fdc88e6bf0e7c982d459ec1f7eb0
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/5/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/gcc/5/default.nix b/pkgs/development/compilers/gcc/5/default.nix
index 3b105143c0bf..a26c078338f3 100644
--- a/pkgs/development/compilers/gcc/5/default.nix
+++ b/pkgs/development/compilers/gcc/5/default.nix
@@ -6,6 +6,7 @@
 , langAda ? false
 , langVhdl ? false
 , langGo ? false
+, langJit ? false
 , profiledCompiler ? false
 , staticCompiler ? false
 , enableShared ? true
@@ -354,6 +355,7 @@ stdenv.mkDerivation ({
         ++ optional langObjC     "objc"
         ++ optional langObjCpp   "obj-c++"
         ++ optionals crossDarwin [ "objc" "obj-c++" ]
+        ++ optional langJit      "jit"
         )
       )
     }
@@ -365,6 +367,7 @@ stdenv.mkDerivation ({
     ${if cross != null then crossConfigureFlags else ""}
     ${if !bootstrap then "--disable-bootstrap" else ""}
     ${if cross == null then platformFlags else ""}
+    ${if langJit then "--enable-host-shared" else ""}
   ";
 
   targetConfig = if cross != null then cross.config else null;
