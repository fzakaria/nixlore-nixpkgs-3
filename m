From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libwiipy: init at 0.6.0
Date: Sun, 20 Dec 2026 16:54:37 +0000
Message-ID: <605120.patch.818c64e6b9b6@nixpkgs.nixlore.dev>
In-Reply-To: <605120@nixpkgs.nixlore.dev>
References: <605120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605120/commits/818c64e6b9b657a186acf41ed663b5c1b898b1d3
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220165437.G9d-chemp7xQ38aWbs4zxcFcy-k5uE3t55ScbD2cJzA@z>

---
 .../python-modules/libwiipy/default.nix       | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/libwiipy/default.nix

diff --git a/pkgs/development/python-modules/libwiipy/default.nix b/pkgs/development/python-modules/libwiipy/default.nix
new file mode 100644
index 000000000000..6f3874398118
--- /dev/null
+++ b/pkgs/development/python-modules/libwiipy/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pycryptodome,
+  requests,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  name = "libwiipy";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "NinjaCheetah";
+    repo = "libWiiPy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KNmytmO9dzXwEawqhKDQoQ7WDqn6o1ZXC31UKPdOQHY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pycryptodome
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "libWiiPy"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A modern Python library for handling files and formats used by the Wii";
+    homepage = "https://github.com/NinjaCheetah/libWiiPy";
+    changelog = "https://github.com/NinjaCheetah/libWiiPy/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+})
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c50a1b5114f9..a7ade8b753bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9816,6 +9816,8 @@ self: super: with self; {
 
   libasyncns = callPackage ../development/python-modules/libasyncns { inherit (pkgs) libasyncns; };
 
+  libwiipy = callPackage ../development/python-modules/libwiipy { };
+
   libcap_ng = callPackage (
     {
       python,
