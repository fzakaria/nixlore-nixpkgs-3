From: "DeimElias" <deimelias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.connector-x: init at 0.4.6
Date: Sun, 11 Jan 2026 05:17:18 +0000
Message-ID: <478929.patch.5e5054189d3b@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/5e5054189d3b430ab6d6244947b7b755949a26ee
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.connector-x: init at 0.4.5

python3Packages.connector-x: init at 0.4.6
---
 .../python-modules/connector-x/default.nix    | 100 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/development/python-modules/connector-x/default.nix

diff --git a/pkgs/development/python-modules/connector-x/default.nix b/pkgs/development/python-modules/connector-x/default.nix
new file mode 100644
index 000000000000..c9e185916b44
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
+  version = "0.4.6";
+  pyproject = true;
+  disable = pythonAtLeast "3.11"; # As described in pyproject.toml
+
+  src = fetchFromGitHub {
+    owner = "sfu-db";
+    repo = "connectorx";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Pcr2PxtP+maW3EgUvNtGamk2xJl5jGbji8FFAwW9wkM=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    pname = finalAttrs.pname;
+    version = finalAttrs.version;
+    src = finalAttrs.src;
+    cargoRoot = finalAttrs.cargoRoot;
+    hash = "sha256-CadGCju9QWBHsaUOknY9RNQ9OL6vlFrjGjSHtz3qi5E=";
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
index 465109afd921..508c6d8883b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3723,6 +3723,8 @@ self: super: with self; {
 
   connection-pool = callPackage ../development/python-modules/connection-pool { };
 
+  connector-x = callPackage ../development/python-modules/connector-x { };
+
   connectrpc = callPackage ../development/python-modules/connectrpc { };
 
   connexion = callPackage ../development/python-modules/connexion { };
