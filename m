From: "Alexandre Px" <al@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] add jsbeautifier
Date: Sun, 25 Sep 2016 19:30:32 +0000
Message-ID: <18958.patch.f54b057c85cc@nixpkgs.nixlore.dev>
In-Reply-To: <18958@nixpkgs.nixlore.dev>
References: <18958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18958/commits/f54b057c85cc477db39e3306ec88bec0cc5fde28
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsbeautifier/default.nix   | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/jsbeautifier/default.nix

diff --git a/pkgs/development/python-modules/jsbeautifier/default.nix b/pkgs/development/python-modules/jsbeautifier/default.nix
new file mode 100644
index 000000000000..b3b203e4ed09
--- /dev/null
+++ b/pkgs/development/python-modules/jsbeautifier/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, python, wrapPython, pytest }:
+
+stdenv.mkDerivation rec {
+  name = "jsbeautifier-1.6.4";
+  src = fetchurl {
+    url = "https://pypi.python.org/packages/e4/76/dcc8f0d76253763fb6d7035be31cb7be5f185d2877faa96759be40ef5e55/${name}.tar.gz";
+    sha256 = "074n8f4ncz5pf0jkkf6i6by30qnaj5208sszaf9p86kgdigcdaf8";
+  };
+
+  buildInputs = [ python wrapPython pytest ];
+
+  installPhase = ''
+      dst=$out/${python.sitePackages}
+      mkdir -p $dst
+      export PYTHONPATH="$dst:$PYTHONPATH"
+      ${python.interpreter} setup.py install --prefix=$out
+      wrapPythonPrograms
+  '';
+
+  meta = {
+    homepage    = "http://jsbeautifier.org";
+    description = "JavaScript unobfuscator and beautifier.";
+    license     = stdenv.lib.licenses.mit;
+        maintainers = with stdenv.lib.maintainers; [ iElectric thoughtpolice cwoac ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 56540965a078..1b3967804b2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -196,6 +196,8 @@ in modules // {
     hdf5 = pkgs.hdf5-mpi;
   };
 
+  jsbeautifier = callPackage ../development/python-modules/jsbeautifier { };
+
   mpi4py = callPackage ../development/python-modules/mpi4py {
     mpi = pkgs.openmpi;
   };
