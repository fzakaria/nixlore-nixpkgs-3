From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolt: patch CVE-2026-150802
Date: Sun, 20 Dec 2026 01:57:32 +0000
Message-ID: <604903.patch.d126602c888a@nixpkgs.nixlore.dev>
In-Reply-To: <604903@nixpkgs.nixlore.dev>
References: <604903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604903/commits/d126602c888a3ea62a87fb46ca100f5d6701a66a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolt/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/do/dolt/package.nix b/pkgs/by-name/do/dolt/package.nix
index 0601eaa2e9c2..112e6f4c99d2 100644
--- a/pkgs/by-name/do/dolt/package.nix
+++ b/pkgs/by-name/do/dolt/package.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchpatch,
   icu,
   lib,
   buildGoModule,
@@ -16,6 +17,14 @@ buildGoModule (finalAttrs: {
     hash = "sha256-OVoREOeVTuRMot6nfpxAfnxRFcTLpZWsIRcg/yk/rMg=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-150802.patch";
+      url = "https://github.com/dolthub/dolt/commit/02e7ca4b840f47e74ab27af7c75fa75c75e70c04.patch";
+      hash = "sha256-3Q9hEdESCXodVHVdd9DNa2Cd6s7//XCgeMjK/cpN3cQ=";
+    })
+  ];
+
   modRoot = "./go";
   subPackages = [ "cmd/dolt" ];
   vendorHash = "sha256-8Ls+ANNiE1yBgZuAnDp+FcU4rCiWwSKGo2jTjXVbWFo=";
