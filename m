From: "Andrew Swanson" <a.swan89@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] adding readlike to python modules
Date: Thu, 01 Mar 2018 21:29:07 +0000
Message-ID: <36189.patch.21ecd5bdb281@nixpkgs.nixlore.dev>
In-Reply-To: <36189@nixpkgs.nixlore.dev>
References: <36189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36189/commits/21ecd5bdb28174e70bbe389a539291d71d21fe84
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
index 3420f36f1dfa..ddf89c7fff16 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -398,6 +398,8 @@ in {
 
   pyxml = disabledIf isPy3k (callPackage ../development/python-modules/pyxml{ });
 
+  readlike = callPackage ../development/python-modules/readlike { };
+
   relatorio = callPackage ../development/python-modules/relatorio { };
 
   ReParser = callPackage ../development/python-modules/ReParser { };
