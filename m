From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pari: fix static build, add withStatic flag
Date: Sat, 24 Oct 2026 20:03:22 +0000
Message-ID: <578481.patch.94a7b5e66afb@nixpkgs.nixlore.dev>
In-Reply-To: <578481@nixpkgs.nixlore.dev>
References: <578481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578481/commits/94a7b5e66afb87fed7c81be07585c88b97781712
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pari/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pari/package.nix b/pkgs/by-name/pa/pari/package.nix
index 58bf0c87100f..35c9282191e8 100644
--- a/pkgs/by-name/pa/pari/package.nix
+++ b/pkgs/by-name/pa/pari/package.nix
@@ -8,6 +8,7 @@
   perl,
   readline,
   texliveBasic,
+  withStatic ? stdenv.hostPlatform.isStatic,
   withThread ? true,
 }:
 
@@ -49,16 +50,31 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureScript = "./Configure";
 
+  configurePlatforms = [ ];
+  dontAddStaticConfigureFlags = true;
+
   configureFlags = [
     "--with-gmp=${lib.getDev gmp}"
     "--with-readline=${lib.getDev readline}"
   ]
-  ++ lib.optional withThread "--mt=pthread";
+  ++ lib.optional withThread "--mt=pthread"
+  ++ lib.optional stdenv.hostPlatform.isStatic "--static";
+
+  # Needing to pass these is arguably a bug.
+  makeFlags = [
+    "AR=${stdenv.cc.targetPrefix}ar"
+    "RANLIB=${stdenv.cc.targetPrefix}ranlib"
+  ];
 
   enableParallelBuilding = true;
 
   buildFlags = [ "all" ];
 
+  installTargets = [
+    "install"
+  ]
+  ++ lib.optional withStatic "install-lib-sta";
+
   meta = {
     homepage = "http://pari.math.u-bordeaux.fr";
     description = "Computer algebra system for high-performance number theory computations";
