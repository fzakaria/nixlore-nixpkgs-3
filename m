From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] edk2-uefi-shell: remove redundant strictDeps
Date: Mon, 28 Dec 2026 03:15:01 +0000
Message-ID: <608323.patch.0daa1050a85b@nixpkgs.nixlore.dev>
In-Reply-To: <608323@nixpkgs.nixlore.dev>
References: <608323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608323/commits/0daa1050a85b188ad2beffb808dcdaf225d2a1ef
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031501.t2BfvoLERGXb2fC-e1ltYtz_jcrAyYM1jCgpdh2Xjd8@z>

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
