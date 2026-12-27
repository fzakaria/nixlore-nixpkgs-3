From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OVMF: backport TPM fixes
Date: Sun, 27 Dec 2026 16:18:44 +0000
Message-ID: <608119.patch.09c660fa4756@nixpkgs.nixlore.dev>
In-Reply-To: <608119@nixpkgs.nixlore.dev>
References: <608119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608119/commits/09c660fa4756f61ac81da5affc6ac69d7f8c2f54
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edk-stable202611 broke TPM support on aarch64 and the fix for
it is only available on the main branch.

(cherry picked from commit d0f5551b34b011dce75d766c2a8352e72cf4fc35)
---
 pkgs/by-name/ov/OVMF/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ov/OVMF/package.nix b/pkgs/by-name/ov/OVMF/package.nix
index dc39ab594a1e..751bc1dd3476 100644
--- a/pkgs/by-name/ov/OVMF/package.nix
+++ b/pkgs/by-name/ov/OVMF/package.nix
@@ -8,6 +8,7 @@
   acpica-tools,
   llvmPackages,
   fetchFromGitLab,
+  fetchpatch,
   python3,
   python3Packages,
   xorriso,
@@ -246,6 +247,10 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
 
   patches = [
     (debian-edk-src + "/debian/patches/OvmfPkg-X64-add-opt-org.tianocore-UninstallMemAttrPr.patch")
+    (fetchpatch {
+      url = "https://github.com/tianocore/edk2/commit/18200168f3a8ae07c5cbc446e2353073551698b5.patch";
+      hash = "sha256-SY+0trXQPkjyzb1S8X0lEguBxzuSaLY/SGhU4bOiirg=";
+    })
   ];
 
   postConfigure = lib.optionalDrvAttr msVarsTemplate ''
