From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.fair-async-rlock: init at 1.0.7
Date: Wed, 04 Nov 2026 00:25:40 +0000
Message-ID: <582923.patch.7a05c2b9bfd6@nixpkgs.nixlore.dev>
In-Reply-To: <582923@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923/commits/7a05c2b9bfd67da4734534f9336a2d1e9b4e75c5
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104002540.a7ivdoRFzHnvHgxLuJAmZSpSrJ4EMKQckzj93x5YBxw@z>

Upstream publishes no tags, so this pins the commit `setup.py` reports as
1.0.7; asked for tags in https://github.com/Joshuaalbert/FairAsyncRLock/issues/31.

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../fair-async-rlock/default.nix              | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/fair-async-rlock/default.nix

diff --git a/pkgs/development/python-modules/fair-async-rlock/default.nix b/pkgs/development/python-modules/fair-async-rlock/default.nix
new file mode 100644
index 000000000000..7a8290b738e4
--- /dev/null
+++ b/pkgs/development/python-modules/fair-async-rlock/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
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
+  # Upstream publishes no tags; this is the commit that `setup.py` reports as
+  # 1.0.7.
+  src = fetchFromGitHub {
+    owner = "Joshuaalbert";
+    repo = "FairAsyncRLock";
+    rev = "7c3ed4e08892638dba262eaf0b1a7b1fad4b2608";
+    hash = "sha256-4Iln4WSQUPfiLRbjNx7mruP8mchVZT8fNXtpEJPJNn4=";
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
