From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] OVMF-inteltdx: fix buildFlags for structuredAttrs, remove redundant attrs
Date: Mon, 28 Dec 2026 03:15:00 +0000
Message-ID: <608323.patch.dfc5744d6619@nixpkgs.nixlore.dev>
In-Reply-To: <608323@nixpkgs.nixlore.dev>
References: <608323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608323/commits/dfc5744d66190beb1d785c3b3209b7027d3123df
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/OVMF-inteltdx/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ov/OVMF-inteltdx/package.nix b/pkgs/by-name/ov/OVMF-inteltdx/package.nix
index a061aebec071..8e1a2a9378b5 100644
--- a/pkgs/by-name/ov/OVMF-inteltdx/package.nix
+++ b/pkgs/by-name/ov/OVMF-inteltdx/package.nix
@@ -11,8 +11,6 @@ edk2.mkDerivation "OvmfPkg/IntelTdx/IntelTdxX64.dsc" (finalAttrs: {
   pname = "OVMF-inteltdx";
   version = lib.getVersion edk2;
 
-  __structuredAttrs = true;
-
   outputs = [
     "out"
     "fd"
@@ -23,7 +21,6 @@ edk2.mkDerivation "OvmfPkg/IntelTdx/IntelTdxX64.dsc" (finalAttrs: {
     nasm
     acpica-tools
   ];
-  strictDeps = true;
 
   hardeningDisable = [
     "format"
@@ -31,7 +28,7 @@ edk2.mkDerivation "OvmfPkg/IntelTdx/IntelTdxX64.dsc" (finalAttrs: {
     "fortify"
   ];
 
-  buildFlags = lib.optionals debug [ "-D DEBUG_ON_SERIAL_PORT=TRUE" ];
+  buildFlags = lib.optionals debug [ "-D" "DEBUG_ON_SERIAL_PORT=TRUE" ];
   buildConfig = if debug then "DEBUG" else "RELEASE";
 
   # Only ship the unified firmware image: TDX attests the initial guest
