From: "fluffy-den" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.codefind: init at 0.1.7
Date: Wed, 02 Dec 2026 21:09:48 +0000
Message-ID: <596806.patch.f3e533eadac6@nixpkgs.nixlore.dev>
In-Reply-To: <596806@nixpkgs.nixlore.dev>
References: <596806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596806/commits/f3e533eadac66b9ad40c0bf62a6892df3752a7c4
X-GitHub-Login: fluffy-den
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
index 000000000000..158e19de5dc8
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
+    maintainers = [ lib.maintainers.fluffy-den ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4aac9b95c65..1b1b472c9ae8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3445,6 +3445,8 @@ self: super: with self; {
 
   codecarbon = callPackage ../development/python-modules/codecarbon { };
 
+  codefind = callPackage ../development/python-modules/codefind { };
+
   codepy = callPackage ../development/python-modules/codepy { };
 
   coffea = callPackage ../development/python-modules/coffea { };
