From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.csexp:_1.5.2_=E2=86=92_1.6.0?=
Date: Mon, 21 Dec 2026 19:57:55 +0000
Message-ID: <605680.patch.29035e66ca36@nixpkgs.nixlore.dev>
In-Reply-To: <605680@nixpkgs.nixlore.dev>
References: <605680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605680/commits/29035e66ca36e8dadcd5a5c5718f81c0accc25f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/csexp/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/csexp/default.nix b/pkgs/development/ocaml-modules/csexp/default.nix
index 5e678aec876a..db165e8d52c4 100644
--- a/pkgs/development/ocaml-modules/csexp/default.nix
+++ b/pkgs/development/ocaml-modules/csexp/default.nix
@@ -7,15 +7,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "csexp";
-  version = "1.5.2";
+  version = "1.6.0";
 
   src = fetchurl {
     url = "https://github.com/ocaml-dune/csexp/releases/download/${finalAttrs.version}/csexp-${finalAttrs.version}.tbz";
-    hash = "sha256-GhTdBLtDeaQZkCSFUGKMd5E6nAfzw1wTcLaWDml3h/8=";
+    hash = "sha256-g82F86+dN9LaaCBc9erTTzR85FGMxQcFkT+oRLJFAqU=";
   };
 
-  minimalOCamlVersion = "4.03";
-
   passthru.tests = {
     inherit liquidsoap;
   };
