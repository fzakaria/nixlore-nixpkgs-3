From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-hypervisor: add knownVulnerabilities
Date: Wed, 16 Dec 2026 02:41:20 +0000
Message-ID: <603035.patch.50d765abe85d@nixpkgs.nixlore.dev>
In-Reply-To: <603035@nixpkgs.nixlore.dev>
References: <603035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603035/commits/50d765abe85d799ec04d4631a604bcad973cedef
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cloud-hypervisor/cloud-hypervisor/security/advisories/GHSA-v7p5-939x-236r
---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index 64eff8e2ab3c..8144b519120a 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -72,5 +72,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "riscv64-linux"
       "x86_64-linux"
     ];
+    knownVulnerabilities = [
+      "GHSA-v7p5-939x-236r Host File Exfiltration via Guest-Triggered QCOW2 Metadata Corruption"
+    ];
   };
 })
