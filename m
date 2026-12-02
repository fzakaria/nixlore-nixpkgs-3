From: "flouffy0" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.codefind: init at 0.1.7
Date: Wed, 02 Dec 2026 21:09:48 +0000
Message-ID: <596806.patch.e593632097a9@nixpkgs.nixlore.dev>
In-Reply-To: <596806@nixpkgs.nixlore.dev>
References: <596806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596806/commits/e593632097a9bbf52f084302c7bdcfb390ece351
X-GitHub-Login: flouffy0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/codefind/default.nix       | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/codefind/default.nix

diff --git a/pkgs/development/python-modules/codefind/default.nix b/pkgs/development/python-modules/codefind/default.nix
new file mode 100644
index 000000000000..acc8699eb825
--- /dev/null
+++ b/pkgs/development/python-modules/codefind/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "codefind";
+  version = "0.1.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "breuleux";
+    repo = "codefind";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4FJmenKJ9d4XD5nIIywkdLUnGGbco71r/UIuSxBITvM=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "codefind" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Find code objects and their referents";
+    homepage = "https://github.com/breuleux/codefind";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.flouffy0 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13e8638d6576..5974cbf7018e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3455,6 +3455,8 @@ self: super: with self; {
 
   codecarbon = callPackage ../development/python-modules/codecarbon { };
 
+  codefind = callPackage ../development/python-modules/codefind { };
+
   codepy = callPackage ../development/python-modules/codepy { };
 
   coffea = callPackage ../development/python-modules/coffea { };
