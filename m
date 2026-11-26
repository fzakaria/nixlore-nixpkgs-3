From: "Pouya Abbassi" <abbassi.pouya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] v2raya: 2.2.7.5 -> 2.5.18
Date: Thu, 26 Nov 2026 01:30:25 +0000
Message-ID: <593383.patch.2d66dc70cac8@nixpkgs.nixlore.dev>
In-Reply-To: <593383@nixpkgs.nixlore.dev>
References: <593383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593383/commits/2d66dc70cac86319e6bd19912bf892eff6531c88
X-GitHub-Login: pouya-abbassi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2raya/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/v2/v2raya/package.nix b/pkgs/by-name/v2/v2raya/package.nix
index 178fc1662975..489c345b7b12 100644
--- a/pkgs/by-name/v2/v2raya/package.nix
+++ b/pkgs/by-name/v2/v2raya/package.nix
@@ -14,13 +14,13 @@
 }:
 let
   pname = "v2raya";
-  version = "2.5.16";
+  version = "2.5.18";
 
   src = fetchFromGitHub {
     owner = "v2rayA";
     repo = "v2rayA";
     tag = "v${version}";
-    hash = "sha256-+nqGhb3cOH/gwdRl41FQ6nsYTiS4uia960MKDox3QaQ=";
+    hash = "sha256-3YRyIh4k1WFBH/VD3O8Naa+DekoWbtKd+CObqfbjPdQ=";
   };
 
   core = buildGoModule {
@@ -29,7 +29,7 @@ let
 
     sourceRoot = "${src.name}/core";
 
-    vendorHash = "sha256-0jMl0unNB5Atau+yKO7n4bR/Y1qzOKSG16S0Cu4lDz8=";
+    vendorHash = "sha256-+qPqtsLScL0UafNnwQK2+bS5g+4KzkabU/Q0kOCpnU8=";
 
     subPackages = [ "./main" ];
 
@@ -54,7 +54,7 @@ let
     offlineCache = fetchYarnDeps {
       yarnLock = "${src}/gui/yarn.lock";
       mirrorUrl = "https://registry.npmjs.org/";
-      hash = "sha256-7HAmziWqrJ3uASgN/CCMdBHxBAOk6O30z3KJ3QCNMM8=";
+      hash = "sha256-vxvvB4xvOiACX3kgY8DEVtnNo3CNoLOtpoouPFTCZ68=s";
     };
 
     env.OUTPUT_DIR = placeholder "out";
