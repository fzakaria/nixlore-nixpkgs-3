From: "tilpner" <till@hoeppner.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_4_19: restore __kernel_fpu_{begin,restore}
Date: Sat, 22 Jun 2019 18:56:15 +0000
Message-ID: <63665.patch.e649185ab55e@nixpkgs.nixlore.dev>
In-Reply-To: <63665@nixpkgs.nixlore.dev>
References: <63665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63665/commits/e649185ab55e97216e92e9a25bc0b8f64c424462
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux commit 12209993e98c5fa1855c467f22a24e3d5b8be205 was backported to
4.19, so add the reverting patch to restore zfs performance.

(cherry picked from commit 0e6d0c12e4dda75d4399cb23871dcbbc2df8d5ed)
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 660a2c475af0..8ff575654252 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14724,6 +14724,7 @@ in
     kernelPatches =
       [ kernelPatches.bridge_stp_helper
         kernelPatches.modinst_arg_list_too_long
+        kernelPatches.export_kernel_fpu_functions
       ];
   };
 
