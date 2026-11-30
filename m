From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] symfpu: add patches from cvc5
Date: Mon, 30 Nov 2026 18:24:43 +0000
Message-ID: <595697.patch.be679b8abcd1@nixpkgs.nixlore.dev>
In-Reply-To: <595697@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697/commits/be679b8abcd10d55169f76e3f6930eb73380928d
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/sy/symfpu/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/pkgs/by-name/sy/symfpu/package.nix b/pkgs/by-name/sy/symfpu/package.nix
index f88d615873fa..b0f70b45febc 100644
--- a/pkgs/by-name/sy/symfpu/package.nix
+++ b/pkgs/by-name/sy/symfpu/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   copyPkgconfigItems,
   makePkgconfigItem,
 }:
@@ -27,6 +28,36 @@ stdenv.mkDerivation (finalAttrs: {
       ."${finalAttrs.version}";
   };
 
+  # Bug fixes not yet in upstream SymFPU
+  patches = lib.optionals (lib.versionAtLeast finalAttrs.version "1.2.0") (
+    map
+      (
+        { name, hash }:
+        fetchpatch2 {
+          url = "https://raw.githubusercontent.com/cvc5/cvc5/cvc5-1.5.0/cmake/deps-utils/symfpu-${name}.patch";
+          inherit hash;
+        }
+      )
+      [
+        {
+          name = "0001-fix-conversions-for-experimental-formats";
+          hash = "sha256-aVkuE1n2mkVvvizMnHMJMnh0rc4K+cuUQ3/xP/y3Obo=";
+        }
+        {
+          name = "0002-fix-unpacked-exponent-width-for-small-formats";
+          hash = "sha256-/r2juL+Dc0g83rBNAGkEnLKg/8ZO6sU/zwurIoGs5Jg=";
+        }
+        {
+          name = "0003-define-cvc5-patch-level";
+          hash = "sha256-C136TdTvul2lq5p4B6PsIWHmL/P3yFAwxjYteA/BQ/w=";
+        }
+        {
+          name = "0004-fix-convert-float-to-sbv-precondition";
+          hash = "sha256-kOlU2Du+EYfMOasRUhJMLzqflXQ+hFn7ja2bpFLfmJU=";
+        }
+      ]
+  );
+
   nativeBuildInputs = [ copyPkgconfigItems ];
 
   pkgconfigItems = [
