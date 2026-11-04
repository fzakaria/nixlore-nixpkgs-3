From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.fair-async-rlock: init at 1.0.7
Date: Wed, 04 Nov 2026 00:25:40 +0000
Message-ID: <582923.patch.96378e299fc9@nixpkgs.nixlore.dev>
In-Reply-To: <582923@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923/commits/96378e299fc9f3222888b7b97af8e8c5b5d59a89
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../fair-async-rlock/default.nix              | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/fair-async-rlock/default.nix

diff --git a/pkgs/development/python-modules/fair-async-rlock/default.nix b/pkgs/development/python-modules/fair-async-rlock/default.nix
new file mode 100644
index 000000000000..a8ccc25bc864
--- /dev/null
+++ b/pkgs/development/python-modules/fair-async-rlock/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fair-async-rlock";
+  version = "1.0.7";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "fair_async_rlock";
+    inherit (finalAttrs) version;
+    hash = "sha256-5GrTJwiUYsfPEaoSozg3agFAlqxClxwabTmKLSatuFI=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "fair_async_rlock" ];
+
+  meta = {
+    description = "Fair, reentrant asynchronous read-write lock";
+    homepage = "https://github.com/Joshuaalbert/FairAsyncRLock";
+    # The classifiers claim Apache-2.0, but the LICENSE file is MIT:
+    # https://github.com/Joshuaalbert/FairAsyncRLock/issues/30
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b43a805219c0..7caa1ac34c19 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5925,6 +5925,8 @@ self: super: with self; {
 
   faicons = callPackage ../development/python-modules/faicons { };
 
+  fair-async-rlock = callPackage ../development/python-modules/fair-async-rlock { };
+
   fairscale = callPackage ../development/python-modules/fairscale { };
 
   fairseq = callPackage ../development/python-modules/fairseq { };
