From: "Jonathan Queiroz" <dev@johnjq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.LEPL: init at 5.1.3
Date: Tue, 22 Oct 2019 08:18:24 +0000
Message-ID: <71644.patch.107ca9779fed@nixpkgs.nixlore.dev>
In-Reply-To: <71644@nixpkgs.nixlore.dev>
References: <71644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71644/commits/107ca9779fedab04876c8028ad77e37bf766b90f
X-GitHub-Login: jqueiroz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lepl/default.nix            | 18 ++++++++++++++++++
 pkgs/top-level/python-packages.nix             |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/lepl/default.nix

diff --git a/pkgs/development/python-modules/lepl/default.nix b/pkgs/development/python-modules/lepl/default.nix
new file mode 100644
index 000000000000..091fd1b453df
--- /dev/null
+++ b/pkgs/development/python-modules/lepl/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, fetchPypi, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "LEPL";
+  version = "5.1.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "15qksjl1shj4gp47wf21h79qcs35h9b54pgdmzj0qd88jdq5qwd8";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = "http://www.acooke.org/lepl/";
+    description = "A recursive descent parser for Python 2.6+";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ jqueiroz ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 36c5c36ddc71..d3685460f16e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3635,6 +3635,8 @@ in {
 
   le = callPackage ../development/python-modules/le { };
 
+  lepl = callPackage ../development/python-modules/lepl { };
+
   lektor = callPackage ../development/python-modules/lektor { };
 
   leveldb = callPackage ../development/python-modules/leveldb { };
