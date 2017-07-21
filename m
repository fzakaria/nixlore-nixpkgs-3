From: "Sauyon Lee" <s@uyon.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python.pkgs.pyobjc: init at 4.0b1
Date: Fri, 21 Jul 2017 02:08:30 +0000
Message-ID: <27530.patch.eda3c11929b4@nixpkgs.nixlore.dev>
In-Reply-To: <27530@nixpkgs.nixlore.dev>
References: <27530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27530/commits/eda3c11929b4e1b4d7d8b9cf74240a35a9ef1157
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyobjc/default.nix         | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc/default.nix

diff --git a/pkgs/development/python-modules/pyobjc/default.nix b/pkgs/development/python-modules/pyobjc/default.nix
new file mode 100644
index 000000000000..fb1f9fd1dd0d
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchPypi, buildPythonPackage }:
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "pyobjc";
+  version = "4.0b1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "16bng6960c1m57nnh1l09ycnyimrqzw9mx9pnyjxn5zzm5kalr37";
+  };
+
+  meta = {
+    description = "A bridge between the Python and Objective-C programming languages";
+    license = stdenv.lib.licenses.mit;
+    maintainers = with stdenv.lib.maintainers; [ sauyon ];
+    homepage = https://pythonhosted.org/pyobjc/;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 64f41c67479f..09cca5b9c575 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17083,6 +17083,7 @@ in {
     };
   };
 
+  pyobjc = callPackage ../development/python-modules/pyobjc {};
 
   pyodbc = buildPythonPackage rec {
     name = "pyodbc-3.0.7";
