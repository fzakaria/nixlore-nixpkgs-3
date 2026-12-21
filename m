From: "Nikita Denissov" <n.denissov@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [Backport release-26.05] cloud-hypervisor: 53.1 -> 55.0
Date: Mon, 21 Dec 2026 05:41:18 +0000
Message-ID: <605351.patch.272b0f339513@nixpkgs.nixlore.dev>
In-Reply-To: <605351@nixpkgs.nixlore.dev>
References: <605351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605351/commits/272b0f339513b9b2bf6a4f3f0616825e954d2781
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: release-26.05 jumps directly from 53.1 to 55.0 (master went 53.0 -> 54.0 -> 54.1 -> 55.0) and removes knownVulnerabilities added in #603035.
---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index 8144b519120a..8cb986537eca 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cloud-hypervisor";
-  version = "53.1";
+  version = "55.0";
 
   src = fetchFromGitHub {
     owner = "cloud-hypervisor";
     repo = "cloud-hypervisor";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4M4d2v49oPrdOsuYUqQZ4DdXBygmY+q8dqbpWjvH71k=";
+    hash = "sha256-KqZkfyRfyujFsCOo8SGRsrHFfZR14DHi8b6Y6ZbMdck=";
   };
 
-  cargoHash = "sha256-QPbGy39LeL/ZLZZt1JHeo1fyMsd1QwSECYG7Aicgu1g=";
+  cargoHash = "sha256-oLn2l4v0tXwnYn0OjjWNTrGO4HSsiMfMrQ+mDbMGB4I=";
 
   separateDebugInfo = true;
 
@@ -72,8 +72,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "riscv64-linux"
       "x86_64-linux"
     ];
-    knownVulnerabilities = [
-      "GHSA-v7p5-939x-236r Host File Exfiltration via Guest-Triggered QCOW2 Metadata Corruption"
-    ];
   };
 })
