From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.comrak: init at 0.0.16
Date: Fri, 11 Dec 2026 18:34:49 +0000
Message-ID: <600953.patch.73844b1ee978@nixpkgs.nixlore.dev>
In-Reply-To: <600953@nixpkgs.nixlore.dev>
References: <600953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600953/commits/73844b1ee97891bf3ac63362443bf3c26cce6141
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211183449.BdpJjeQjWxMGj0u1SB2MmjLqmHoYcGTQi0KLiCWweKg@z>

(cherry picked from commit b5931bbbe07c3784ae54dca47ef319c1aee947ae)
---
 .../python-modules/comrak/default.nix         | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/comrak/default.nix

diff --git a/pkgs/development/python-modules/comrak/default.nix b/pkgs/development/python-modules/comrak/default.nix
new file mode 100644
index 000000000000..a79d3f205cf2
--- /dev/null
+++ b/pkgs/development/python-modules/comrak/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  rustPlatform,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "comrak";
+  version = "0.0.16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lmmx";
+    repo = "comrak";
+    tag = "py-${finalAttrs.version}";
+    hash = "sha256-W2cZvE1zP+moM6q/LsGzWTdR7oXyoKmY4cnyyhU3CcA=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-FVburduePJwF8CdaEo0gn7wVqJUDJwYX7QOngPal/fw=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  pythonImportsCheck = [
+    "comrak"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Python bindings for the Comrak Rust library, a fast CommonMark/GFM parser";
+    homepage = "https://github.com/lmmx/comrak";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73306f103e30..77bcd344c153 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3645,6 +3645,8 @@ self: super: with self; {
 
   compressed-tensors = callPackage ../development/python-modules/compressed-tensors { };
 
+  comrak = callPackage ../development/python-modules/comrak { };
+
   concord232 = callPackage ../development/python-modules/concord232 { };
 
   concurrent-log-handler = callPackage ../development/python-modules/concurrent-log-handler { };
