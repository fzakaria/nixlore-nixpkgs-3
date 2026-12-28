From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] OVMF-amdsev: fix buildFlags for structuredAttrs, remove redundant attrs
Date: Mon, 28 Dec 2026 03:14:58 +0000
Message-ID: <608323.patch.03fd47f9794b@nixpkgs.nixlore.dev>
In-Reply-To: <608323@nixpkgs.nixlore.dev>
References: <608323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608323/commits/03fd47f9794bbc9e2bc9e1a8f12ceb35c3d6c741
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/OVMF-amdsev/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ov/OVMF-amdsev/package.nix b/pkgs/by-name/ov/OVMF-amdsev/package.nix
index 218a84e6e538..072a81d50845 100644
--- a/pkgs/by-name/ov/OVMF-amdsev/package.nix
+++ b/pkgs/by-name/ov/OVMF-amdsev/package.nix
@@ -16,14 +16,11 @@ edk2.mkDerivation "OvmfPkg/AmdSev/AmdSevX64.dsc" (finalAttrs: {
     "fd"
   ];
 
-  __structuredAttrs = true;
-
   nativeBuildInputs = [
     util-linux
     nasm
     acpica-tools
   ];
-  strictDeps = true;
 
   hardeningDisable = [
     "format"
@@ -31,7 +28,7 @@ edk2.mkDerivation "OvmfPkg/AmdSev/AmdSevX64.dsc" (finalAttrs: {
     "fortify"
   ];
 
-  buildFlags = lib.optionals debug [ "-D DEBUG_ON_SERIAL_PORT=TRUE" ];
+  buildFlags = lib.optionals debug [ "-D" "DEBUG_ON_SERIAL_PORT=TRUE" ];
   buildConfig = if debug then "DEBUG" else "RELEASE";
 
   # The AmdSev platform embeds a grub image, built by the PREBUILD hook
