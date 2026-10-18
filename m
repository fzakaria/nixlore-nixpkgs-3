From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.isochron: init at 0.1.0
Date: Sun, 18 Oct 2026 20:20:37 +0000
Message-ID: <575738.patch.1c972670ff2f@nixpkgs.nixlore.dev>
In-Reply-To: <575738@nixpkgs.nixlore.dev>
References: <575738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575738/commits/1c972670ff2fd6b6bc32f8007b35f1a056752f79
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/isochron/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/isochron/default.nix

diff --git a/pkgs/development/python-modules/isochron/default.nix b/pkgs/development/python-modules/isochron/default.nix
new file mode 100644
index 000000000000..3619787ac96f
--- /dev/null
+++ b/pkgs/development/python-modules/isochron/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+
+  # build deps
+  hatchling,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "isochron";
+  version = "0.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "agentine";
+    repo = "isochron";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Jlz2mg8NTQ1PQM+sWxq8rnbonAn03R+0R+UfEZqmx6o=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [
+    "isochron"
+  ];
+
+  meta = {
+    description = "";
+    homepage = "https://github.com/agentine/isochron";
+    changelog = "https://github.com/agentine/isochron/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "isochron";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7cf933c96562..1a2dea12bd8a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8820,6 +8820,8 @@ self: super: with self; {
 
   iso8601 = callPackage ../development/python-modules/iso8601 { };
 
+  isochron = callPackage ../development/python-modules/isochron { };
+
   isocodes = callPackage ../development/python-modules/isocodes { };
 
   isodate = callPackage ../development/python-modules/isodate { };
