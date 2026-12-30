From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.punkreq: init at 0.4.1
Date: Wed, 30 Dec 2026 00:04:50 +0000
Message-ID: <609207.patch.33d5cd42601c@nixpkgs.nixlore.dev>
In-Reply-To: <609207@nixpkgs.nixlore.dev>
References: <609207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609207/commits/33d5cd42601c54391b851ac7e284aefe834d0ed3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/punkreq/default.nix        | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/punkreq/default.nix

diff --git a/pkgs/development/python-modules/punkreq/default.nix b/pkgs/development/python-modules/punkreq/default.nix
new file mode 100644
index 000000000000..a128f644c1c3
--- /dev/null
+++ b/pkgs/development/python-modules/punkreq/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  httpunk,
+  pytestCheckHook,
+  pytest-asyncio,
+  trustme,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "punkreq";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gi0baro";
+    repo = "punkreq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yXMN+pJfdsdqj5f95gE+o5wrXEEzJoPK2BzVHpIzim8=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    httpunk
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    trustme
+  ];
+
+  preCheck = ''
+    rm -rf punkreq/
+  '';
+
+  pythonImportsCheck = [
+    "punkreq"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "An async HTTP client on top of httpunk";
+    homepage = "https://github.com/gi0baro/punkreq";
+    changelog = "https://github.com/gi0baro/punkreq/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pbsds ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c2e058c207c..90e77e4cf141 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14629,6 +14629,8 @@ self: super: with self; {
 
   pulumiverse-talos = callPackage pkgs.pulumiPackages.pulumiverse-talos.sdks.python.override { };
 
+  punkreq = callPackage ../development/python-modules/punkreq { };
+
   puppetparser = callPackage ../development/python-modules/puppetparser { };
 
   pure-cdb = callPackage ../development/python-modules/pure-cdb { };
