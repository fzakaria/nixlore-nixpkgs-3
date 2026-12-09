From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vulkan-volk: hardcode libvulkan path
Date: Wed, 09 Dec 2026 15:08:02 +0000
Message-ID: <599872.patch.a1c73078cc71@nixpkgs.nixlore.dev>
In-Reply-To: <599872@nixpkgs.nixlore.dev>
References: <599872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599872/commits/a1c73078cc7101d197766af82b230499d79eab8c
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

volkInitialize() dlopen()s libvulkan.so.1 by bare name. This fails
unless libvulkan is already loaded or on the library search path. Use
the vulkan-loader store path instead.
---
 .../vulkan-volk/hardcode-libvulkan-path.patch | 26 ++++++++++++++++++
 pkgs/by-name/vu/vulkan-volk/package.nix       | 27 +++++++++++++++++++
 pkgs/by-name/vu/vulkan-volk/test.c            |  6 +++++
 3 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/vu/vulkan-volk/hardcode-libvulkan-path.patch
 create mode 100644 pkgs/by-name/vu/vulkan-volk/test.c

diff --git a/pkgs/by-name/vu/vulkan-volk/hardcode-libvulkan-path.patch b/pkgs/by-name/vu/vulkan-volk/hardcode-libvulkan-path.patch
new file mode 100644
index 000000000000..519ceb7b6b62
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-volk/hardcode-libvulkan-path.patch
@@ -0,0 +1,26 @@
+--- a/volk.c
++++ b/volk.c
+@@ -91,9 +91,9 @@
+ 	// note: function pointer is cast through void function pointer to silence cast-function-type warning on gcc8
+ 	vkGetInstanceProcAddr = (PFN_vkGetInstanceProcAddr)(void(*)(void))GetProcAddress(module, "vkGetInstanceProcAddr");
+ #elif defined(__APPLE__)
+-	void* module = dlopen("libvulkan.dylib", RTLD_NOW | RTLD_LOCAL);
++	void* module = dlopen("@vulkan-loader@/lib/libvulkan.dylib", RTLD_NOW | RTLD_LOCAL);
+ 	if (!module)
+-		module = dlopen("libvulkan.1.dylib", RTLD_NOW | RTLD_LOCAL);
++		module = dlopen("@vulkan-loader@/lib/libvulkan.1.dylib", RTLD_NOW | RTLD_LOCAL);
+ 	// modern versions of macOS don't search /usr/local/lib automatically contrary to what man dlopen says
+ 	// Vulkan SDK uses this as the system-wide installation location, so we're going to fallback to this if all else fails
+ 	if (!module && getenv("DYLD_FALLBACK_LIBRARY_PATH") == NULL)
+@@ -124,9 +124,9 @@
+ #ifdef VOLK_USE_DEEPBIND
+ 	flags |= RTLD_DEEPBIND; // Prevent libvulkan.so from resolving Vulkan symbols via volk's own exports
+ #endif
+-	void* module = dlopen("libvulkan.so.1", flags);
++	void* module = dlopen("@vulkan-loader@/lib/libvulkan.so.1", flags);
+ 	if (!module)
+-		module = dlopen("libvulkan.so", flags);
++		module = dlopen("@vulkan-loader@/lib/libvulkan.so", flags);
+ 	if (!module)
+ 		return VK_ERROR_INITIALIZATION_FAILED;
+ 	VOLK_DISABLE_GCC_PEDANTIC_WARNINGS
diff --git a/pkgs/by-name/vu/vulkan-volk/package.nix b/pkgs/by-name/vu/vulkan-volk/package.nix
index 45757845ccf7..d86ddc3f2a95 100644
--- a/pkgs/by-name/vu/vulkan-volk/package.nix
+++ b/pkgs/by-name/vu/vulkan-volk/package.nix
@@ -2,8 +2,11 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  replaceVars,
+  runCommandCC,
   cmake,
   vulkan-headers,
+  vulkan-loader,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,11 +20,35 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bewo8ZLkNrM9ja5QdXzfdcPaakKtDH0uV8TtGSTv/Q8=";
   };
 
+  patches = [
+    # Android is excluded because it has its own Vulkan loader, see
+    # https://github.com/KhronosGroup/Vulkan-Loader/blob/main/README.md
+    (replaceVars ./hardcode-libvulkan-path.patch {
+      vulkan-loader = lib.getLib vulkan-loader;
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ vulkan-headers ];
 
   cmakeFlags = [ "-DVOLK_INSTALL=1" ];
 
+  passthru.tests = {
+    initialize =
+      runCommandCC "vulkan-volk-initialize-test"
+        {
+          buildInputs = [
+            finalAttrs.finalPackage
+            vulkan-headers
+          ];
+        }
+        ''
+          $CC ${./test.c} -lvolk -o test
+          ./test
+          touch $out
+        '';
+  };
+
   meta = {
     description = "Meta loader for Vulkan API";
     homepage = "https://github.com/zeux/volk";
diff --git a/pkgs/by-name/vu/vulkan-volk/test.c b/pkgs/by-name/vu/vulkan-volk/test.c
new file mode 100644
index 000000000000..3439c33103e3
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-volk/test.c
@@ -0,0 +1,6 @@
+#include <volk.h>
+
+int main(void)
+{
+	return volkInitialize() != VK_SUCCESS;
+}
