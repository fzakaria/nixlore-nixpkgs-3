From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.mcap-ros2-support: init at 0.6.0
Date: Thu, 14 May 2026 20:29:27 +0000
Message-ID: <520196.patch.4604bd676caf@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196/commits/4604bd676cafe6614702534f44d17e4be66ee544
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260514202927.DvjfYFp2vlp9GFNExTh7MB378DDjdjPobq_7qzw0qB4@z>

---
 .../mcap-ros2-support/default.nix             | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/mcap-ros2-support/default.nix

diff --git a/pkgs/development/python-modules/mcap-ros2-support/default.nix b/pkgs/development/python-modules/mcap-ros2-support/default.nix
new file mode 100644
index 000000000000..7368cd1c4483
--- /dev/null
+++ b/pkgs/development/python-modules/mcap-ros2-support/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  #build-system
+  setuptools,
+
+  #dependencies
+  mcap,
+
+  #tests-inputs
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mcap-ros2-support";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "foxglove";
+    repo = "mcap";
+    tag = "releases/python/mcap-ros2-support/v${finalAttrs.version}";
+    hash = "sha256-DzXce7PP/4qL/wY7Mn6JOsb28TAOcoLulSLnO8c+djw=";
+    fetchLFS = true;
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python/mcap-ros2-support";
+
+  build-system = [ setuptools ];
+
+  dependencies = [ mcap ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "mcap_ros2" ];
+
+  meta = {
+    changelog = "https://github.com/foxglove/mcap/releases/tag/${finalAttrs.src.tag}";
+    description = "mcap-ros2-support Python library";
+    homepage = "https://mcap.dev/";
+    downloadPage = "https://github.com/foxglove/mcap/tree/main/python/mcap-ros2-support";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 68e4264de3b6..6cd3275ee7cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10879,6 +10879,8 @@ self: super: with self; {
 
   mcap = callPackage ../development/python-modules/mcap { };
 
+  mcap-ros2-support = callPackage ../development/python-modules/mcap-ros2-support { };
+
   mccabe = callPackage ../development/python-modules/mccabe { };
 
   mcdreforged = callPackage ../development/python-modules/mcdreforged { };
