From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/52] imgtool: rename from mcuboot-imgtool
Date: Sun, 04 Oct 2026 18:44:15 +0000
Message-ID: <570239.patch.386c4a2f3795@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/386c4a2f3795d7f6d4c30eea5cc4b638526b2da4
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/im/imgtool/package.nix         | 37 +++++++++++++++++++++
 pkgs/by-name/mc/mcuboot-imgtool/package.nix | 37 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 3 files changed, 38 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/im/imgtool/package.nix
 delete mode 100644 pkgs/by-name/mc/mcuboot-imgtool/package.nix

diff --git a/pkgs/by-name/im/imgtool/package.nix b/pkgs/by-name/im/imgtool/package.nix
new file mode 100644
index 000000000000..601cee4ac683
--- /dev/null
+++ b/pkgs/by-name/im/imgtool/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "imgtool";
+  version = "2.5.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-iHyGn5wkN2xjp8PGT1U8PQ+2n7pWhCdPwm2H5ANj7HQ=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeBuildInputs = with python3Packages; [ setuptools ];
+
+  propagatedBuildInputs = with python3Packages; [
+    cbor2
+    click
+    cryptography
+    intelhex
+    pyyaml
+  ];
+
+  meta = {
+    description = "MCUboot's image signing and key management";
+    homepage = "https://github.com/mcu-tools/mcuboot/tree/main/scripts";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ otavio ];
+    mainProgram = "imgtool";
+  };
+})
diff --git a/pkgs/by-name/mc/mcuboot-imgtool/package.nix b/pkgs/by-name/mc/mcuboot-imgtool/package.nix
deleted file mode 100644
index 601cee4ac683..000000000000
--- a/pkgs/by-name/mc/mcuboot-imgtool/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  python3Packages,
-  nix-update-script,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "imgtool";
-  version = "2.5.2";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-iHyGn5wkN2xjp8PGT1U8PQ+2n7pWhCdPwm2H5ANj7HQ=";
-  };
-
-  passthru.updateScript = nix-update-script { };
-
-  nativeBuildInputs = with python3Packages; [ setuptools ];
-
-  propagatedBuildInputs = with python3Packages; [
-    cbor2
-    click
-    cryptography
-    intelhex
-    pyyaml
-  ];
-
-  meta = {
-    description = "MCUboot's image signing and key management";
-    homepage = "https://github.com/mcu-tools/mcuboot/tree/main/scripts";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ otavio ];
-    mainProgram = "imgtool";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 432e0c485cbd..da24dd88466c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1899,6 +1899,7 @@ mapAliases {
   mbedtls_2 = throw "'mbedtls_2' has been removed as it reached its end of life. Migrate to 'mbedtls'.";
   mcomix3 = throw "'mcomix3' has been renamed to/replaced by 'mcomix'"; # Converted to throw 2025-10-27
   mcphost = throw "'mcphost' has been removed as it was marked discontinued upstream"; # Added 2026-07-08
+  mcuboot-imgtool = warnAlias "'mcuboot-imgtool' has been renamed to 'imgtool'" imgtool; # Added 2026-12-28
   mdbook-alerts = throw "'mdbook-alerts' has been removed because it is deprecated and natively supported by mdbook since version 0.5.0"; # Added 2026-01-07
   mdbook-linkcheck = throw "'mdbook-linkcheck' has been removed and replaced by 'mdbook-linkcheck2' due to incompatibility with mdbook version 0.5.0+"; # Added 2026-03-03
   mdt = throw "'mdt' has been renamed to/replaced by 'md-tui'"; # Converted to throw 2025-10-27
