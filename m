From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beadwork: fix tests on aarch64-linux
Date: Tue, 15 Dec 2026 19:50:42 +0000
Message-ID: <602925.patch.d6237fd87822@nixpkgs.nixlore.dev>
In-Reply-To: <602925@nixpkgs.nixlore.dev>
References: <602925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602925/commits/d6237fd8782268d5ead597afda1ee7bc394bbf81
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beadwork/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/be/beadwork/package.nix b/pkgs/by-name/be/beadwork/package.nix
index 4ab4f1444691..e65868755140 100644
--- a/pkgs/by-name/be/beadwork/package.nix
+++ b/pkgs/by-name/be/beadwork/package.nix
@@ -5,6 +5,7 @@
   gitMinimal,
   nix-update-script,
   versionCheckHook,
+  fetchpatch,
 }:
 
 buildGoModule (finalAttrs: {
@@ -20,6 +21,14 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-LjqZSI7F3C8GyNrPK/BwG9QTmNg89hFAvhUuBjmbHTU=";
 
+  patches = [
+    # TestFindAsset's fake release has no linux_arm64 asset
+    (fetchpatch {
+      url = "https://github.com/jallum/beadwork/commit/d018fa5b5d1a8220aa02224080174aa127214cf4.patch";
+      hash = "sha256-DEj+8JVrQp4SuvwIE5kvboEK9E582TGHAGIOZlbOmXA=";
+    })
+  ];
+
   subPackages = [ "cmd/bw" ];
 
   nativeCheckInputs = [
