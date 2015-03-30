From: "Alexander V. Nikolaev" <avn@daemon.hole.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add gccgo build for GCC 4.9
Date: Mon, 30 Mar 2015 08:05:58 +0000
Message-ID: <7081.patch.33120d9891e9@nixpkgs.nixlore.dev>
In-Reply-To: <7081@nixpkgs.nixlore.dev>
References: <7081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7081/commits/33120d9891e9a3cb7d55626675aa1fd9cd9b57d2
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e099d17fb10..5b071a63cad6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3573,6 +3573,14 @@ let
     langGo = true;
   });
 
+  gccgo49 = wrapCC (gcc49.cc.override {
+    name = "gccgo49";
+    langCC = true; #required for go.
+    langC = true;
+    langGo = true;
+    profiledCompiler = false;
+  });
+
   ghdl = wrapCC (import ../development/compilers/gcc/4.3 {
     inherit stdenv fetchurl gmp mpfr noSysDirs gnat;
     texinfo = texinfo4;
