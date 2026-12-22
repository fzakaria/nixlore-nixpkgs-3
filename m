From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.type-lens: init at 0.2.6
Date: Tue, 22 Dec 2026 17:52:32 +0000
Message-ID: <606050.patch.394514b38641@nixpkgs.nixlore.dev>
In-Reply-To: <606050@nixpkgs.nixlore.dev>
References: <606050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606050/commits/394514b38641848abde07e27f63d3fe4fd5eb9ed
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/type-lens/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/type-lens/default.nix

diff --git a/pkgs/development/python-modules/type-lens/default.nix b/pkgs/development/python-modules/type-lens/default.nix
new file mode 100644
index 000000000000..b72f788fbc87
--- /dev/null
+++ b/pkgs/development/python-modules/type-lens/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  eval-type-backport,
+  typing-extensions,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "type-lens";
+  version = "0.2.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "litestar-org";
+    repo = "type-lens";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hM+j/Bgbz0ZfkRdNZTBu3fD+QtGUIqJwS8uZNbLLhNg=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    eval-type-backport
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "type_lens" ];
+
+  meta = {
+    description = "Runtime type introspection utilities";
+    homepage = "https://https://github.com/litestar-org/type-lens";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+})
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7cf933c96562..ebf73c919f24 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21882,6 +21882,8 @@ self: super: with self; {
 
   ty = callPackage ../development/python-modules/ty { inherit (pkgs) ty; };
 
+  type-lens = callPackage ../development/python-modules/type-lens { };
+
   typechecks = callPackage ../development/python-modules/typechecks { };
 
   typecode = callPackage ../development/python-modules/typecode { };
