From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] cheroot: init at 5.5.0
Date: Fri, 01 Sep 2017 16:39:55 +0000
Message-ID: <28858.patch.6e8b400f00d6@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/6e8b400f00d66161fd7e92df2f1a2ea72a90eba4
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cheroot/default.nix           | 16 ++++++++++++++++
 pkgs/top-level/python-packages.nix               |  1 +
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/python-modules/cheroot/default.nix

diff --git a/pkgs/development/python-modules/cheroot/default.nix b/pkgs/development/python-modules/cheroot/default.nix
new file mode 100644
index 000000000000..4e5dac23e1f5
--- /dev/null
+++ b/pkgs/development/python-modules/cheroot/default.nix
@@ -0,0 +1,16 @@
+{ stdenv, buildPythonPackage, fetchurl, python }:
+
+with python.pkgs;
+
+buildPythonPackage rec {
+  name = "cheroot-${version}";
+  version = "5.5.0";
+
+  src = fetchurl {
+    url = "mirror://pypi/c/cheroot/${name}.tar.gz";
+    sha256 = "1fhyk8lgs2blfx4zjvwsy6f0ynrs5fwnnr3qf07r6c4j3gwlkqsr";
+  };
+
+  buildInputs = [ setuptools_scm pytest portend mock ];
+  propagatedBuildInputs = [ six ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 09f22d7b15a9..b3af0dac9235 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2811,6 +2811,7 @@ in {
     };
   });
 
+  cheroot = callPackage ../development/python-modules/cheroot {};
 
   cjson = buildPythonPackage rec {
     name = "python-cjson-${version}";
