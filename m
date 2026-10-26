From: "TMLoew" <46111712+TMLoew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.canvasapi: init at 3.6.0
Date: Mon, 26 Oct 2026 06:54:06 +0000
Message-ID: <579104.patch.118dfa635024@nixpkgs.nixlore.dev>
In-Reply-To: <579104@nixpkgs.nixlore.dev>
References: <579104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579104/commits/118dfa6350240640a57e14c1b3b4681575fbe111
X-GitHub-Login: TMLoew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026065406.3yq0edLUJM1Z6faYBqGj6UPqLkRgspx7yMB66K5137I@z>

canvasapi is a Python wrapper for the Instructure Canvas LMS REST API,
maintained by the University of Central Florida.

https://github.com/ucfopen/canvasapi

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/canvasapi/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/canvasapi/default.nix

diff --git a/pkgs/development/python-modules/canvasapi/default.nix b/pkgs/development/python-modules/canvasapi/default.nix
new file mode 100644
index 000000000000..2b1bc7a40bf9
--- /dev/null
+++ b/pkgs/development/python-modules/canvasapi/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  arrow,
+  pytz,
+  requests,
+
+  # tests
+  pytestCheckHook,
+  requests-mock,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "canvasapi";
+  version = "3.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ucfopen";
+    repo = "canvasapi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-o89rt5Bwz71io1hYwTslm3Q1LMaB8trcfntNcXftF8Y=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    arrow
+    pytz
+    requests
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  pythonImportsCheck = [ "canvasapi" ];
+
+  meta = {
+    description = "Python API wrapper for Instructure's Canvas LMS";
+    homepage = "https://github.com/ucfopen/canvasapi";
+    changelog = "https://github.com/ucfopen/canvasapi/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ TMLoew ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d84e3f631310..2420b28fb98e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2903,6 +2903,8 @@ self: super: with self; {
 
   cantools = callPackage ../development/python-modules/cantools { };
 
+  canvasapi = callPackage ../development/python-modules/canvasapi { };
+
   capstone = callPackage ../development/python-modules/capstone { inherit (pkgs) capstone; };
 
   capstone_4 = callPackage ../development/python-modules/capstone/4.nix {
