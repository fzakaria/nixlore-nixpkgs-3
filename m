From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.formerly: init at 0.1.0
Date: Wed, 30 Dec 2026 08:09:13 +0000
Message-ID: <609331.patch.f8e4bf09498a@nixpkgs.nixlore.dev>
In-Reply-To: <609331@nixpkgs.nixlore.dev>
References: <609331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609331/commits/f8e4bf09498a72d88c337dffd5af5914f3b6fbfd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230080913.S_RxmXY1gSl3LdhwVWKc6i67LIIstXEhLuNo9y16tm4@z>

---
 .../python-modules/formerly/default.nix       | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/formerly/default.nix

diff --git a/pkgs/development/python-modules/formerly/default.nix b/pkgs/development/python-modules/formerly/default.nix
new file mode 100644
index 000000000000..02f688d29ca5
--- /dev/null
+++ b/pkgs/development/python-modules/formerly/default.nix
@@ -0,0 +1,36 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  lib,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "formerly";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "scrapy";
+    repo = "formerly";
+    tag = finalAttrs.version;
+    hash = "sha256-RjL9I0noNRfSSt52tTQoBRaPg4VyHmxlkjRIYZseXHU=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonImportsCheck = [ "formerly" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/scrapy/formerly/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    description = "Deprecate a class that users inherit from";
+    homepage = "https://github.com/scrapy/formerly";
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5001b8069b8e..fabd596a4f6b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6660,6 +6660,8 @@ self: super: with self; {
 
   formencode = callPackage ../development/python-modules/formencode { };
 
+  formerly = callPackage ../development/python-modules/formerly { };
+
   formulae = callPackage ../development/python-modules/formulae { };
 
   formulaic = callPackage ../development/python-modules/formulaic { };
