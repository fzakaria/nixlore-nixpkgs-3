From: "Sasha Delly" <shura.sdll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pyro4: init at 4.59
Date: Mon, 15 May 2017 14:34:34 +0000
Message-ID: <25804.patch.5b5fffacd45d@nixpkgs.nixlore.dev>
In-Reply-To: <25804@nixpkgs.nixlore.dev>
References: <25804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25804/commits/5b5fffacd45d1f0b0f1a9cada756a8d499e72d19
X-GitHub-Login: aptlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyro4/default.nix          | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +-
 2 files changed, 66 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/pyro4/default.nix

diff --git a/pkgs/development/python-modules/pyro4/default.nix b/pkgs/development/python-modules/pyro4/default.nix
new file mode 100644
index 000000000000..34852634b111
--- /dev/null
+++ b/pkgs/development/python-modules/pyro4/default.nix
@@ -0,0 +1,63 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, python
+, serpent
+, dill
+, msgpack
+, six
+, isPy27
+}:
+let 
+  selectors34 = buildPythonPackage rec {
+    name = "${pname}-${version}";
+    pname = "selectors34";
+    version = "1.1";
+
+    src = fetchPypi {
+      inherit pname version;      
+      sha256 = "0lmw1fp60qzcl1a0n0vfzfn7j7mrkbkiag6ipkmilij6j0xp9cw4";
+    };
+
+    propagatedBuildInputs = [ six ];
+
+    doCheck = isPy27;
+
+    meta = with stdenv.lib; {
+      description = "a backport of the selectors module from Python 3.4";
+      homepage = https://github.com/berkerpeksag/selectors34;
+      license = licenses.psfl;
+      maintainers = with maintainers; [ sdll ];
+    };
+
+  };
+in buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "Pyro4";
+  version = "4.59";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0f1anx4gg5w719hvh104bixldzdylkw04m3zmganyfx8sbdxlfba";
+  };
+
+  propagatedBuildInputs = [
+    selectors34
+    serpent
+  ];
+  buildInputs = [    
+    msgpack
+    dill
+  ];
+
+  checkPhase = ''
+    ${python.interpreter} setup.py test
+  '';
+  
+  meta = with stdenv.lib; {
+    description = "distributed object middleware for Python (RPC)";
+    homepage = https://github.com/irmen/Pyro4;
+    license = licenses.mit;
+    maintainers = with maintainers; [ sdll ];
+    };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec5a6300687f..34cbf057ab35 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31348,7 +31348,9 @@ EOF
 
   smart_open = callPackage ../development/python-modules/smart_open { };
   
-  serpent = callPackage ../development/python-modules/serpent { };  
+  serpent = callPackage ../development/python-modules/serpent { };
+
+  pyro4 = callPackage ../development/python-modules/pyro4 { };    
 
 });
 
