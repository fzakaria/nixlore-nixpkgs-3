From: "tilpner" <till@hoeppner.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pymdown-extensions: init at 6.0
Date: Fri, 14 Dec 2018 15:14:56 +0000
Message-ID: <52063.patch.bf40759eacc9@nixpkgs.nixlore.dev>
In-Reply-To: <52063@nixpkgs.nixlore.dev>
References: <52063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52063/commits/bf40759eacc90874ad2f0eb5ed441ca091dd7ecb
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pymdown-extensions/default.nix            | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymdown-extensions/default.nix

diff --git a/pkgs/development/python-modules/pymdown-extensions/default.nix b/pkgs/development/python-modules/pymdown-extensions/default.nix
new file mode 100644
index 000000000000..f2ac9f5aa30b
--- /dev/null
+++ b/pkgs/development/python-modules/pymdown-extensions/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytest
+, pyyaml
+, pygments
+, markdown
+}:
+
+buildPythonPackage rec {
+  pname = "pymdown-extensions";
+  version = "6.0";
+
+  src = fetchPypi {
+    extension = "tar.gz";
+    inherit pname version;
+    sha256 = "1pclfrfvzbazpsikarnvzdbcx2a71wr2zp12rqd2jfx0nlvczw3c";
+  };
+
+  propagatedBuildInputs = [ markdown ];
+
+  checkInputs = [ pytest pyyaml pygments ];
+
+  meta = {
+    description = "Extension pack for Python Markdown";
+    homepage = https://github.com/facelessuser/pymdown-extensions/;
+    # TODO: exceptions?
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e159a6b1d53..6e0207141444 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5026,6 +5026,8 @@ in {
 
   aiohue = callPackage ../development/python-modules/aiohue { };
 
+  pymdown-extensions = callPackage ../development/python-modules/pymdown-extensions { };
+
   PyMVGLive = callPackage ../development/python-modules/pymvglive { };
 
   coinmarketcap = callPackage ../development/python-modules/coinmarketcap { };
