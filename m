From: "Clemens Fruhwirth" <clemens@endorphin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.aiorpcX: init at 0.10.2
Date: Mon, 21 Jan 2019 11:52:17 +0000
Message-ID: <54417.patch.35857b74d16c@nixpkgs.nixlore.dev>
In-Reply-To: <54417@nixpkgs.nixlore.dev>
References: <54417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54417/commits/35857b74d16c353380c848a9131d054a31a06da2
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiorpcX/default.nix        | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiorpcX/default.nix

diff --git a/pkgs/development/python-modules/aiorpcX/default.nix b/pkgs/development/python-modules/aiorpcX/default.nix
new file mode 100644
index 000000000000..92a5753e9843
--- /dev/null
+++ b/pkgs/development/python-modules/aiorpcX/default.nix
@@ -0,0 +1,21 @@
+{ lib, fetchPypi, buildPythonPackage, pythonOlder, attrs }:
+
+buildPythonPackage rec {
+  pname = "aiorpcX";
+  version = "0.10.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1p88k15jh0d2a18pnnbfcamsqi2bxvmmhpizmdlxfdxf8vy5ggyj";
+  };
+
+  disabled = pythonOlder "3.6";
+
+  propagatedBuildInputs = [ attrs ];
+
+  meta = {
+    description = "Transport, protocol and framing-independent async RPC client and server implementation.";
+    license = lib.licenses.mit;
+    homepage = https://github.com/kyuupichan/aiorpcX;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 629a4c55ad94..50fb6860795d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5195,6 +5195,8 @@ in {
 
   casttube = callPackage ../development/python-modules/casttube { };
 
+  aiorpcX = callPackage ../development/python-modules/aiorpcX { };
+
 });
 
 in fix' (extends overrides packages)
