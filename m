From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perfetto: 59.2 -> 60.0
Date: Mon, 21 Dec 2026 17:43:36 +0000
Message-ID: <605626.patch.16c94eb84f47@nixpkgs.nixlore.dev>
In-Reply-To: <605626@nixpkgs.nixlore.dev>
References: <605626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605626/commits/16c94eb84f474df40a88226ce13d154f82588d3c
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perfetto/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/perfetto/package.nix b/pkgs/by-name/pe/perfetto/package.nix
index 4b9136c7da0a..da4021bcac6d 100644
--- a/pkgs/by-name/pe/perfetto/package.nix
+++ b/pkgs/by-name/pe/perfetto/package.nix
@@ -95,7 +95,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "perfetto";
-  version = "59.2";
+  version = "60.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google";
     repo = "perfetto";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nLNCXU388saxREO/IbH95ChhnPFsk1keLR2KnLOAPsk=";
+    hash = "sha256-4LylbareoqAhXRrTcZOwTEumRNrrABBNwEXl2BXmATk=";
   };
 
   outputs = [
@@ -112,7 +112,13 @@ stdenv.mkDerivation (finalAttrs: {
     "tools"
   ];
 
-  patches = [ ];
+  patches = [
+    # TODO: remove once support for Clang23 is included in a release
+    (fetchpatch2 {
+      url = "https://github.com/google/perfetto/commit/2be7dfed0074c8996d923730c14d6bccaf86c923.patch?full_index=1";
+      hash = "sha256-0Jbo8QeQF2JNqHhnWvJXBSPG5rMG2umGei/bEeMt51o=";
+    })
+  ];
 
   # Upstream includes its own tooling to download its deps, we have to disable it to make it use the ones from the PATH.
   postPatch = ''
