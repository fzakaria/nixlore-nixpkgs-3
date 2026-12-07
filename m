From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/67] rocmPackages_10.amdsmi: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:12 +0000
Message-ID: <598757.patch.986dca603fce@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/986dca603fce6fd4663de3ebfbbdac0c1d3640cd
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130512.YkwVcu4TH6i_2IAVjy76uTVOfPHn-bWWyHeXoiuG1UU@z>

---
 .../rocm-modules/10/amdsmi/default.nix        | 27 ++++++--------
 .../amdsmi/drm-struct-redefinition-fix.patch  | 35 -------------------
 pkgs/development/rocm-modules/10/default.nix  |  6 ++--
 3 files changed, 13 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/10/amdsmi/drm-struct-redefinition-fix.patch

diff --git a/pkgs/development/rocm-modules/10/amdsmi/default.nix b/pkgs/development/rocm-modules/10/amdsmi/default.nix
index d483dde8b6e8..a0b4b91f31bf 100644
--- a/pkgs/development/rocm-modules/10/amdsmi/default.nix
+++ b/pkgs/development/rocm-modules/10/amdsmi/default.nix
@@ -6,6 +6,8 @@
   cmake,
   pkg-config,
   libdrm,
+  libmnl,
+  libnl,
   python,
   wrapPython,
   autoPatchelfHook,
@@ -15,44 +17,33 @@ let
   esmi_ib_src = fetchFromGitHub {
     owner = "amd";
     repo = "esmi_ib_library";
-    tag = "esmi_pkg_ver-4.2";
-    hash = "sha256-czF9ezkAO0PuDkXh8y639AcOZH+KVcWiXPX74H5W/nw=";
+    # https://github.com/ROCm/rocm-systems/blob/therock-10.0/projects/amdsmi/CMakeLists.txt#L263
+    rev = "d494a3194ceb4cc4dbb2debf9fcbe8773c6d3bef";
+    hash = "sha256-StSYzyIujaH8UJIRpfJC0lf+oVT9fWflJgQONvRqu70=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amdsmi";
-  version = "7.2.4";
+  version = "10.0";
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/amdsmi"
       "shared"
     ];
-    hash = "sha256-TFi+3txemvV6K827e8S3hZOd9jcj4Qzop6V9CdKrpLg=";
+    hash = "sha256-yhgSwRk9vL40bmnAE3im7DOXy6uMA7NTZxPp5fQC7Qo=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/amdsmi";
 
   postPatch = ''
-    substituteInPlace goamdsmi_shim/CMakeLists.txt \
-      --replace-fail "amd_smi)" ${"'"}''${AMD_SMI_TARGET})' \
-      --replace-fail 'target_link_libraries(''${GOAMDSMI_SHIM_TARGET} -L' '#'
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "if(NOT latest_esmi_tag STREQUAL current_esmi_tag)" "if(OFF)"
-
     # Manually unpack esmi_ib_src and add amd_hsmp.h so execute-process git clone doesn't run
     cp -rf --no-preserve=mode ${esmi_ib_src} ./esmi_ib_library
     mkdir -p ./esmi_ib_library/include/asm
     cp ./include/amd_smi/impl/amd_hsmp.h ./esmi_ib_library/include/asm/amd_hsmp.h
   '';
 
-  patches = [
-    # Fix error: redefinition of 'struct drm_color_ctm_3x4'
-    # https://github.com/ROCm/amdsmi/pull/165
-    ./drm-struct-redefinition-fix.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -62,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libdrm
+    libmnl
+    libnl
   ];
 
   cmakeFlags = [
diff --git a/pkgs/development/rocm-modules/10/amdsmi/drm-struct-redefinition-fix.patch b/pkgs/development/rocm-modules/10/amdsmi/drm-struct-redefinition-fix.patch
deleted file mode 100644
index caf23edcef57..000000000000
--- a/pkgs/development/rocm-modules/10/amdsmi/drm-struct-redefinition-fix.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From b8b4a6bcfe35ba9539a120cfd16573123ddd9241 Mon Sep 17 00:00:00 2001
-From: "Sv. Lockal" <lockalsash@gmail.com>
-Date: Mon, 15 Dec 2025 03:46:35 +0800
-Subject: [PATCH] Fix compilation with libdrm-2.4.130
-
-Fix error: redefinition of 'struct drm_color_ctm_3x4'.
-
-drm_color_ctm_3x4 structure is now defined in https://github.com/torvalds/linux/commit/e5719e7f19009d4fbedf685fc22eec9cd8de154f#diff-4c51fb416ec7cc69566cd7b795ee57eb070aa1006ad65d6962081f039ffb2718
-
-As this structure is unused and not a part of amdsmi public interface,
-it is safe to remove it.
----
- include/amd_smi/impl/amdgpu_drm.h | 9 ---------
- 1 file changed, 9 deletions(-)
-
-diff --git a/include/amd_smi/impl/amdgpu_drm.h b/include/amd_smi/impl/amdgpu_drm.h
-index b56a5ac4b..0e483d13b 100644
---- a/include/amd_smi/impl/amdgpu_drm.h
-+++ b/include/amd_smi/impl/amdgpu_drm.h
-@@ -1625,15 +1625,6 @@ struct drm_amdgpu_info_uq_metadata {
- #define AMDGPU_FAMILY_GC_11_5_0			150 /* GC 11.5.0 */
- #define AMDGPU_FAMILY_GC_12_0_0			152 /* GC 12.0.0 */
- 
--/* FIXME wrong namespace! */
--struct drm_color_ctm_3x4 {
--	/*
--	 * Conversion matrix with 3x4 dimensions in S31.32 sign-magnitude
--	 * (not two's complement!) format.
--	 */
--	__u64 matrix[12];
--};
--
- #if defined(__cplusplus)
- }
- #endif
diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 103f28ede75e..69e30357cdfc 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -74,9 +74,9 @@ let
     ## packages ##
     // {
 
-      #amdsmi = pyPackages.callPackage ./amdsmi {
-      #  inherit (self) rocmUpdateScript;
-      #};
+      amdsmi = pyPackages.callPackage ./amdsmi {
+        inherit (self) rocmUpdateScript;
+      };
 
       aqlprofile = self.callPackage ./aqlprofile { };
 
