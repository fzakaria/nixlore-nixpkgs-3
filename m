From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_hardkernel_4_14: don't apply interpreter-trunc patch
Date: Sat, 16 Feb 2019 00:04:05 +0000
Message-ID: <55861.patch.60b5347fb538@nixpkgs.nixlore.dev>
In-Reply-To: <55861@nixpkgs.nixlore.dev>
References: <55861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55861/commits/60b5347fb53823a59346df0705b795ea6c6aacc5
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only 4.14.y versions that need the patch are 4.14.99 and 4.14.100.
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f27260d8e164..e340aaaffd53 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14616,7 +14616,6 @@ in
     kernelPatches = [
       kernelPatches.bridge_stp_helper
       kernelPatches.modinst_arg_list_too_long
-      kernelPatches.interpreter-trunc
     ];
   };
 
