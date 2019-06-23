From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pythonPackages.entrypoint2: init at 0.0.6
Date: Sun, 23 Jun 2019 15:42:52 +0000
Message-ID: <63692.patch.e2e80a141ced@nixpkgs.nixlore.dev>
In-Reply-To: <63692@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692/commits/e2e80a141ced3874350fc1203463a866eb62ab2a
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/entrypoint2/default.nix    | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/entrypoint2/default.nix

diff --git a/pkgs/development/python-modules/entrypoint2/default.nix b/pkgs/development/python-modules/entrypoint2/default.nix
new file mode 100644
index 000000000000..a09a6b0105d1
--- /dev/null
+++ b/pkgs/development/python-modules/entrypoint2/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, buildPythonPackage, fetchPypi, decorator, EasyProcess, nose, pathpy }:
+
+buildPythonPackage rec {
+  pname = "entrypoint2";
+  version = "0.0.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1vpqqc4nff6658nyvzz3hr0mvdwr97x1wbvndjn78n54y91s4wms";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt --replace "argparse" ""
+    substituteInPlace ./entrypoint2/__init__.py \
+      --replace "except UsageError, e:" "except UsageError as e:"
+  '';
+
+  propagatedBuildInputs = [ decorator ];
+  checkInputs = [ EasyProcess nose pathpy ];
+
+  checkPhase = ''
+    runHook preCheck
+    nosetests
+    runHook postCheck
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Easy to use command-line interface for python modules, fork of entrypoint";
+    homepage = https://github.com/ponty/entrypoint2;
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ gerschtli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 37bff28c18f7..078429f2ab7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2276,6 +2276,8 @@ in {
 
   elementpath = callPackage ../development/python-modules/elementpath { };
 
+  entrypoint2 = callPackage ../development/python-modules/entrypoint2 { };
+
   entrypoints = callPackage ../development/python-modules/entrypoints { };
 
   enzyme = callPackage ../development/python-modules/enzyme {};
