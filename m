From: "Andrew Swanson" <andrew@swanso.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.readlike: init at 0.1.2
Date: Sat, 31 Mar 2018 19:52:28 +0000
Message-ID: <38255.patch.da57cd4a1165@nixpkgs.nixlore.dev>
In-Reply-To: <38255@nixpkgs.nixlore.dev>
References: <38255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38255/commits/da57cd4a1165407fb5361630e0eaa0d8a5ac6207
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/readlike/default.nix       | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/readlike/default.nix

diff --git a/pkgs/development/python-modules/readlike/default.nix b/pkgs/development/python-modules/readlike/default.nix
new file mode 100644
index 000000000000..295cc8c04696
--- /dev/null
+++ b/pkgs/development/python-modules/readlike/default.nix
@@ -0,0 +1,20 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "readlike";
+  version = "0.1.2";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ck65ycw51f4xnbh4sg9axgbl81q3azpzvd5f2nvrv2fla9m8r08";
+  };
+  name = "${pname}-${version}";
+ 
+  meta = {
+    homepage = http://jangler.info/code/readlike;
+    description = "GNU Readline-like line editing module";
+    license = lib.licenses.mit;
+  };
+}  
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b58728ba1687..a371ea7acfed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -400,6 +400,8 @@ in {
 
   relatorio = callPackage ../development/python-modules/relatorio { };
 
+  readlike = callPackage  ../development/python-modules/readlike { };
+
   pyzufall = callPackage ../development/python-modules/pyzufall { };
 
   rhpl = disabledIf isPy3k (callPackage ../development/python-modules/rhpl {});
