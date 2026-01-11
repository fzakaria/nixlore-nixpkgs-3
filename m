From: "DeimElias" <deimelias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.connector-x: init at 0.4.5
Date: Sun, 11 Jan 2026 05:17:18 +0000
Message-ID: <478929.patch.e39ebcf984a6@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/e39ebcf984a62e0c51bda1db1ebb4784d5c2a7be
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260111051718.-aOy-vzYvq6ItoLJabB4QpAu2lMr7TtsvARZnW31eVc@z>

---
 .../python-modules/connector-x/default.nix    | 100 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/development/python-modules/connector-x/default.nix

diff --git a/pkgs/development/python-modules/connector-x/default.nix b/pkgs/development/python-modules/connector-x/default.nix
new file mode 100644
index 000000000000..897bd7751c03
--- /dev/null
+++ b/pkgs/development/python-modules/connector-x/default.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  buildPythonPackage,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf,
+  bzip2,
+  openssl,
+  sqlite,
+  xz,
+  pkgs,
+  zlib,
+  cargo,
+  krb5,
+  libkrb5,
+  python,
+  runCommand,
+  pythonAtLeast,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "connector-x";
+  version = "0.4.5";
+  pyproject = true;
+  disable = pythonAtLeast "3.10"; # As described in pyproject.toml
+
+  src = fetchFromGitHub {
+    owner = "sfu-db";
+    repo = "connector-x";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-gdd+YwPmm2h11VOVe7ei38mwEEjsdCfK7uTDNeY2UVY=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    pname = finalAttrs.pname;
+    version = finalAttrs.version;
+    src = finalAttrs.src;
+    cargoRoot = finalAttrs.cargoRoot;
+    hash = "sha256-jYHaVvjAo9MfyWcK3KSrtlSik4K23q4U5UMoPkEKO/E=";
+  };
+  cargoRoot = "connectorx-python";
+
+  build-system = [ rustPlatform.maturinBuildHook ];
+
+  nativeBuildInputs = [
+    cargo
+    pkg-config
+    protobuf
+    rustPlatform.cargoSetupHook
+    rustPlatform.cargoBuildHook
+    rustPlatform.cargoInstallHook
+    rustPlatform.bindgenHook
+    (pkgs.__splicedPackages.krb5 or krb5) # Python consumes the original
+  ];
+
+  buildInputs = [
+    (pkgs.__splicedPackages.zstd or pkgs.zstd) # Python also consumes this one...
+    bzip2
+    openssl
+    sqlite
+    xz
+    zlib
+    libkrb5
+  ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  maturinBuildFlags = [
+    "-m"
+    "connectorx-python/Cargo.toml"
+  ];
+  passthru.tests.import-test =
+    runCommand "connectorx-import-check"
+      {
+        nativeBuildInputs = [
+          (python.withPackages (ps: [
+            ps.connector-x
+            ps.pandas
+          ]))
+        ];
+      }
+      ''
+        python -c "import connectorx; import pandas; print('Import successful!')"
+        touch $out
+      '';
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fastest library to load data from DB to DataFrames in Rust and Python";
+    homepage = "https://github.com/sfu-db/connector-x";
+    changelog = "https://github.com/sfu-db/connector-x/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ deimelias ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85854a912bbd..f43f8faca1c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3092,6 +3092,8 @@ self: super: with self; {
 
   connection-pool = callPackage ../development/python-modules/connection-pool { };
 
+  connector-x = callPackage ../development/python-modules/connector-x { };
+
   connexion = callPackage ../development/python-modules/connexion { };
 
   connio = callPackage ../development/python-modules/connio { };
