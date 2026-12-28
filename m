From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] OVMF: make buildFlags compatible with structuredAttrs
Date: Mon, 28 Dec 2026 03:14:56 +0000
Message-ID: <608323.patch.1fcc27db1835@nixpkgs.nixlore.dev>
In-Reply-To: <608323@nixpkgs.nixlore.dev>
References: <608323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608323/commits/1fcc27db18356b9147e8d950382a4fea779fcad5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031456.KN9_OJBBs8J0kDMk2Lk6-ML3ahXw4WogYM1cm3DVz5g@z>

---
 pkgs/by-name/ov/OVMF/package.nix | 43 +++++++++++++++++++-------------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ov/OVMF/package.nix b/pkgs/by-name/ov/OVMF/package.nix
index 751bc1dd3476..5b3efb797276 100644
--- a/pkgs/by-name/ov/OVMF/package.nix
+++ b/pkgs/by-name/ov/OVMF/package.nix
@@ -217,24 +217,31 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isNone "relro";
 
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
