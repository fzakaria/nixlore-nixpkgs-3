From: "hensoko" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.solixble: init at 3.9.0
Date: Tue, 15 Dec 2026 20:23:10 +0000
Message-ID: <602938.patch.87b8e34dcbd9@nixpkgs.nixlore.dev>
In-Reply-To: <602938@nixpkgs.nixlore.dev>
References: <602938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602938/commits/87b8e34dcbd95277449d063678f4085358c1b54a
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
index 000000000000..9861cda57bd5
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
+  propagatedBuildInputs = [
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
index 02eb2203c948..37a41895af9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19919,6 +19919,8 @@ self: super: with self; {
 
   solidpython2 = callPackage ../development/python-modules/solidpython2 { };
 
+  solixble = callPackage ../development/python-modules/solixble { };
+
   solo-python = callPackage ../development/python-modules/solo-python { };
 
   solyx-energy-api-client = callPackage ../development/python-modules/solyx-energy-api-client { };
