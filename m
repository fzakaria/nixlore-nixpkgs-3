From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] OVMF-cloud-hypervisor: fix buildFlags for structuredAttrs, remove redundant attrs
Date: Mon, 28 Dec 2026 03:14:59 +0000
Message-ID: <608323.patch.f4f38059c381@nixpkgs.nixlore.dev>
In-Reply-To: <608323@nixpkgs.nixlore.dev>
References: <608323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608323/commits/f4f38059c3814e6100e22c3b465bdd854d26d27e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031459.hsEJihWDQSIRFl3AHjyGprxSpp2xro1qvMxcOgpEgBY@z>

---
 .../ov/OVMF-cloud-hypervisor/package.nix      | 45 ++++++++++---------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
index aa0e71380764..7ca06663a8b5 100644
--- a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
+++ b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
@@ -80,8 +80,6 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
     llvmPackages.llvm
   ];
 
-  strictDeps = true;
-
   hardeningDisable = [
     "format"
     "stackprotector"
@@ -90,24 +88,31 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
   ];
 
   buildFlags =
-    # IPv6 has no reason to be disabled.
-    [ "-D NETWORK_IP6_ENABLE=TRUE" ]
-    ++ lib.optionals debug [ "-D DEBUG_ON_SERIAL_PORT=TRUE" ]
-    ++ lib.optionals sourceDebug [ "-D SOURCE_DEBUG_ENABLE=TRUE" ]
-    ++ lib.optionals secureBoot [ "-D SECURE_BOOT_ENABLE=TRUE" ]
-    ++ lib.optionals systemManagementModeRequired [ "-D SMM_REQUIRE=TRUE" ]
-    ++ lib.optionals fdSize2MB [ "-D FD_SIZE_2MB" ]
-    ++ lib.optionals fdSize4MB [ "-D FD_SIZE_4MB" ]
-    ++ lib.optionals httpSupport [
-      "-D NETWORK_HTTP_ENABLE=TRUE"
-      "-D NETWORK_HTTP_BOOT_ENABLE=TRUE"
-    ]
-    ++ lib.optionals tlsSupport [ "-D NETWORK_TLS_ENABLE=TRUE" ]
-    ++ lib.optionals tpmSupport [
-      "-D TPM_ENABLE"
-      "-D TPM2_ENABLE"
-      "-D TPM2_CONFIG_ENABLE"
-    ];
+    lib.concatMap
+      (f: [
+        "-D"
+        f
+      ])
+      (
+        # IPv6 has no reason to be disabled.
+        [ "NETWORK_IP6_ENABLE=TRUE" ]
+        ++ lib.optionals debug [ "DEBUG_ON_SERIAL_PORT=TRUE" ]
+        ++ lib.optionals sourceDebug [ "SOURCE_DEBUG_ENABLE=TRUE" ]
+        ++ lib.optionals secureBoot [ "SECURE_BOOT_ENABLE=TRUE" ]
+        ++ lib.optionals systemManagementModeRequired [ "SMM_REQUIRE=TRUE" ]
+        ++ lib.optionals fdSize2MB [ "FD_SIZE_2MB" ]
+        ++ lib.optionals fdSize4MB [ "FD_SIZE_4MB" ]
+        ++ lib.optionals httpSupport [
+          "NETWORK_HTTP_ENABLE=TRUE"
+          "NETWORK_HTTP_BOOT_ENABLE=TRUE"
+        ]
+        ++ lib.optionals tlsSupport [ "NETWORK_TLS_ENABLE=TRUE" ]
+        ++ lib.optionals tpmSupport [
+          "TPM_ENABLE"
+          "TPM2_ENABLE"
+          "TPM2_CONFIG_ENABLE"
+        ]
+      );
 
   buildConfig = if debug then "DEBUG" else "RELEASE";
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Qunused-arguments";
