From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] OVMF-inteltdx: fix buildFlags for structuredAttrs, remove redundant attrs
Date: Mon, 28 Dec 2026 03:15:00 +0000
Message-ID: <608323.patch.ea28b8308281@nixpkgs.nixlore.dev>
In-Reply-To: <608323@nixpkgs.nixlore.dev>
References: <608323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608323/commits/ea28b83082815e7ba7adf896e9a2b43195d24df5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031500.GkVWapsmpxaiCmZtw90VJp7HSMFB4XBxHWv-blsc7HE@z>

---
 pkgs/by-name/ov/OVMF-inteltdx/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ov/OVMF-inteltdx/package.nix b/pkgs/by-name/ov/OVMF-inteltdx/package.nix
index a061aebec071..4df448aa495d 100644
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
@@ -31,7 +28,10 @@ edk2.mkDerivation "OvmfPkg/IntelTdx/IntelTdxX64.dsc" (finalAttrs: {
     "fortify"
   ];
 
-  buildFlags = lib.optionals debug [ "-D DEBUG_ON_SERIAL_PORT=TRUE" ];
+  buildFlags = lib.optionals debug [
+    "-D"
+    "DEBUG_ON_SERIAL_PORT=TRUE"
+  ];
   buildConfig = if debug then "DEBUG" else "RELEASE";
 
   # Only ship the unified firmware image: TDX attests the initial guest
