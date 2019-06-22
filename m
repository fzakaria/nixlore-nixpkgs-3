From: "tilpner" <till@hoeppner.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_4_14: restore __kernel_fpu_{begin,restore}
Date: Sat, 22 Jun 2019 18:56:14 +0000
Message-ID: <63665.patch.f817fd00ff6e@nixpkgs.nixlore.dev>
In-Reply-To: <63665@nixpkgs.nixlore.dev>
References: <63665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63665/commits/f817fd00ff6ed50b7fa065444c56d1f847b1a827
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux commit 12209993e98c5fa1855c467f22a24e3d5b8be205 was backported to
4.14, so add the reverting patch to restore zfs performance.

(cherry picked from commit 71b4b7b4c7ccbc6c51a7ace81930715722620ff2)
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 952e536b0e6b..660a2c475af0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14716,6 +14716,7 @@ in
         # when adding a new linux version
         kernelPatches.cpu-cgroup-v2."4.11"
         kernelPatches.modinst_arg_list_too_long
+        kernelPatches.export_kernel_fpu_functions
       ];
   };
 
