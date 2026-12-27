From: "Maximilian Stock" <mxmlnstock@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hoymiles-wifi: init at 0.7.4
Date: Sun, 27 Dec 2026 12:52:20 +0000
Message-ID: <608032.patch.800b64f174d2@nixpkgs.nixlore.dev>
In-Reply-To: <608032@nixpkgs.nixlore.dev>
References: <608032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608032/commits/800b64f174d2c0396309b3edfccf13286a2e4b5a
X-GitHub-Login: maximumstock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hoymiles-wifi/default.nix  | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/hoymiles-wifi/default.nix

diff --git a/pkgs/development/python-modules/hoymiles-wifi/default.nix b/pkgs/development/python-modules/hoymiles-wifi/default.nix
new file mode 100644
index 000000000000..a8503d6517a3
--- /dev/null
+++ b/pkgs/development/python-modules/hoymiles-wifi/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build-system
+  setuptools,
+  # dependencies
+  protobuf,
+  crcmod,
+  cryptography,
+}:
+
+buildPythonPackage rec {
+  pname = "hoymiles-wifi";
+  version = "0.7.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "suaveolent";
+    repo = "hoymiles-wifi";
+    tag = "v${version}";
+    hash = "sha256-M/Emj/3qnENvq0R0hxtjy5RxbG1ecekRDpPF0XJrxiU=";
+  };
+
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [
+    protobuf
+    crcmod
+    cryptography
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "hoymiles_wifi" ];
+
+  meta = {
+    changelog = "https://github.com/suaveolent/hoymiles-wifi/releases/tag/${src.tag}";
+    description = "Library to communicate with Hoymiles DTUs and HMS WiFi enabled microinverters via protobuf";
+    homepage = "https://github.com/suaveolent/hoymiles-wifi";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.maximumstock ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fee3d10b8d48..f3b1d93e2b91 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7983,6 +7983,8 @@ self: super: with self; {
 
   housekeeping = callPackage ../development/python-modules/housekeeping { };
 
+  hoymiles-wifi = callPackage ../development/python-modules/hoymiles-wifi { };
+
   hpack = callPackage ../development/python-modules/hpack { };
 
   hpccm = callPackage ../development/python-modules/hpccm { };
