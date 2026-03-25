From: "Sergey Silaev" <hello@8am.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.punq: init at 0.9.0
Date: Wed, 25 Mar 2026 11:51:11 +0000
Message-ID: <503348.patch.5cfc8708f84f@nixpkgs.nixlore.dev>
In-Reply-To: <503348@nixpkgs.nixlore.dev>
References: <503348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503348/commits/5cfc8708f84fe4d61868ecaee22cb8ea7b14a12c
X-GitHub-Login: sesav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260325115111.i0T2VEUDEJg8wDj9DTz4qj39dvKWhm3xfJnq293itCA@z>

Required by django-modern-rest's test application.

Assisted-by: OpenCode (OpenAI GPT-6.1 Sol)
---
 .../python-modules/punq/default.nix           | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/punq/default.nix

diff --git a/pkgs/development/python-modules/punq/default.nix b/pkgs/development/python-modules/punq/default.nix
new file mode 100644
index 000000000000..f99290a0631b
--- /dev/null
+++ b/pkgs/development/python-modules/punq/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  typing-extensions,
+
+  # tests
+  attrs,
+  expects,
+  pytestCheckHook,
+  sqlalchemy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "punq";
+  version = "0.9.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "bobthemighty";
+    repo = "punq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NuRPh+afwsJhX4bYhe65gUVcSH4g5gyIvC2r/5RFN+Q=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ typing-extensions ];
+
+  nativeCheckInputs = [
+    attrs
+    expects
+    pytestCheckHook
+    # `punq/__init__.py` doctests import sqlalchemy (run via --doctest-modules)
+    sqlalchemy
+  ];
+
+  pythonImportsCheck = [ "punq" ];
+
+  meta = {
+    changelog = "https://github.com/bobthemighty/punq/releases/tag/v${finalAttrs.version}";
+    description = "Unintrusive dependency injection library for Python";
+    homepage = "https://github.com/bobthemighty/punq";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sesav ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5fbe9d039471..29b410292aa6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14603,6 +14603,8 @@ self: super: with self; {
 
   puppetparser = callPackage ../development/python-modules/puppetparser { };
 
+  punq = callPackage ../development/python-modules/punq { };
+
   pure-cdb = callPackage ../development/python-modules/pure-cdb { };
 
   pure-eval = callPackage ../development/python-modules/pure-eval { };
