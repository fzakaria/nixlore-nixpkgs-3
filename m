From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.gherkin-official: init at 43.1.1
Date: Tue, 15 Dec 2026 21:57:49 +0000
Message-ID: <602972.patch.fd428407b474@nixpkgs.nixlore.dev>
In-Reply-To: <602972@nixpkgs.nixlore.dev>
References: <602972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602972/commits/fd428407b47499c5a5e3ac297ef93125f3d6b06a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gherkin-official/default.nix              | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/gherkin-official/default.nix

diff --git a/pkgs/development/python-modules/gherkin-official/default.nix b/pkgs/development/python-modules/gherkin-official/default.nix
new file mode 100644
index 000000000000..71415a570d5f
--- /dev/null
+++ b/pkgs/development/python-modules/gherkin-official/default.nix
@@ -0,0 +1,48 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytestCheckHook,
+  typing-extensions,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "gherkin-official";
+  version = "43.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cucumber";
+    repo = "gherkin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CIp8h1UAfZ1Tz7vY58zx/D0/fawjDI42yiNqsJE7aW4=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.13.0,<0.14.0' uv_build
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "gherkin" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/cucumber/gherkin/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    description = "Parser and compiler for the Gherkin language";
+    homepage = "https://github.com/cucumber/gherkin/tree/main/python";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02eb2203c948..d138a6132db4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7025,6 +7025,8 @@ self: super: with self; {
 
   ghdiff = callPackage ../development/python-modules/ghdiff { };
 
+  gherkin-official = callPackage ../development/python-modules/gherkin-official { };
+
   ghmap = callPackage ../development/python-modules/ghmap { };
 
   ghome-foyer-api = callPackage ../development/python-modules/ghome-foyer-api { };
