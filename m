From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.httpunk: init at 0.6.0
Date: Wed, 30 Dec 2026 00:04:49 +0000
Message-ID: <609207.patch.b83b85a44f29@nixpkgs.nixlore.dev>
In-Reply-To: <609207@nixpkgs.nixlore.dev>
References: <609207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609207/commits/b83b85a44f29e886a7f245d612c2f0996b623a4e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpunk/default.nix        | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/httpunk/default.nix

diff --git a/pkgs/development/python-modules/httpunk/default.nix b/pkgs/development/python-modules/httpunk/default.nix
new file mode 100644
index 000000000000..99528f8f41a6
--- /dev/null
+++ b/pkgs/development/python-modules/httpunk/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo,
+  rustc,
+  pytestCheckHook,
+  pytest-asyncio,
+  trustme,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "httpunk";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gi0baro";
+    repo = "httpunk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-z2Ylqhu1+3cQjSJ6E5gd5MvPaFs4MN05trge/FyK4Ag=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-fo7Z2AVGIKa0ylS4H0PnYVHee/pe8xBPgj5zxUUp1zo=";
+  };
+
+  build-system = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    trustme
+  ];
+
+  preCheck = ''
+    rm -rf httpunk/
+  '';
+
+  pythonImportsCheck = [
+    "httpunk"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "The Rust HTTP library for Python";
+    homepage = "https://github.com/gi0baro/httpunk";
+    changelog = "https://github.com/gi0baro/httpunk/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pbsds ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fcd9153317d3..5c2e058c207c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8077,6 +8077,8 @@ self: super: with self; {
 
   httptools = callPackage ../development/python-modules/httptools { };
 
+  httpunk = callPackage ../development/python-modules/httpunk { };
+
   httpx = callPackage ../development/python-modules/httpx { };
 
   httpx-aiohttp = callPackage ../development/python-modules/httpx-aiohttp { };
