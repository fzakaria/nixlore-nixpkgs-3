From: "fluffy-den" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.codefind: init at 0.1.7
Date: Wed, 02 Dec 2026 21:09:48 +0000
Message-ID: <596806.patch.d8711d609447@nixpkgs.nixlore.dev>
In-Reply-To: <596806@nixpkgs.nixlore.dev>
References: <596806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596806/commits/d8711d609447db0461ba7a019339f632d45bf17b
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202210948.2GnkCQz3zV0gmo9VVL-w4VEkiW_jdFMhiASRdriP_RY@z>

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
index 6b547a49a506..d2c3a534a1ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3419,6 +3419,8 @@ self: super: with self; {
 
   codecarbon = callPackage ../development/python-modules/codecarbon { };
 
+  codefind = callPackage ../development/python-modules/codefind { };
+
   codepy = callPackage ../development/python-modules/codepy { };
 
   coffea = callPackage ../development/python-modules/coffea { };
