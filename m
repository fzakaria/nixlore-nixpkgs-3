From: "hensoko" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.solixble: init at 3.9.0
Date: Wed, 16 Dec 2026 21:43:09 +0000
Message-ID: <603422.patch.527361ed6620@nixpkgs.nixlore.dev>
In-Reply-To: <603422@nixpkgs.nixlore.dev>
References: <603422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603422/commits/527361ed6620608809d4f3594ea31d3ee6e35a03
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/solixble/default.nix       | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/solixble/default.nix

diff --git a/pkgs/development/python-modules/solixble/default.nix b/pkgs/development/python-modules/solixble/default.nix
new file mode 100644
index 000000000000..6965ebbabd49
--- /dev/null
+++ b/pkgs/development/python-modules/solixble/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  bleak,
+  bleak-retry-connector,
+  cryptography,
+  pycryptodome,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "SolixBLE";
+  version = "3.9.0";
+
+  src = fetchFromGitHub {
+    owner = "flip-dots";
+    repo = "SolixBLE";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7tgQHYagJi3ECiW/gQzx+ptx7KHdWyHSXOfk5cnaGOs=";
+  };
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  dependencies = [
+    bleak
+    bleak-retry-connector
+    cryptography
+    pycryptodome
+  ];
+
+  pythonImportsCheck = [
+    "SolixBLE"
+  ];
+
+  meta = {
+    description = "Library to monitor and controll Anker Solix Power stations";
+    homepage = "https://github.com/flip-dots/SolixBLE";
+    changelog = "https://github.com/flip-dots/SolixBLE/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      hensoko
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4aac9b95c65..c7eb42137e53 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19921,6 +19921,8 @@ self: super: with self; {
 
   solidpython2 = callPackage ../development/python-modules/solidpython2 { };
 
+  solixble = callPackage ../development/python-modules/solixble { };
+
   solo-python = callPackage ../development/python-modules/solo-python { };
 
   solyx-energy-api-client = callPackage ../development/python-modules/solyx-energy-api-client { };
