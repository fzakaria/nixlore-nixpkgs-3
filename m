From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] edk2-uefi-shell: remove redundant strictDeps
Date: Mon, 28 Dec 2026 03:15:01 +0000
Message-ID: <608323.patch.c551cecd0075@nixpkgs.nixlore.dev>
In-Reply-To: <608323@nixpkgs.nixlore.dev>
References: <608323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608323/commits/c551cecd0075c6d3bd0a0475356b0be3e064eb12
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edk2-uefi-shell/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ed/edk2-uefi-shell/package.nix b/pkgs/by-name/ed/edk2-uefi-shell/package.nix
index bcb59b8bea0a..3a701762e63e 100644
--- a/pkgs/by-name/ed/edk2-uefi-shell/package.nix
+++ b/pkgs/by-name/ed/edk2-uefi-shell/package.nix
@@ -21,7 +21,6 @@ edk2.mkDerivation "ShellPkg/ShellPkg.dsc" (finalAttrs: {
     llvmPackages.bintools
     llvmPackages.llvm
   ];
-  strictDeps = true;
 
   env = {
     # Set explicitly to use Python 3 from nixpkgs. Otherwise, the build system will detect and try to
