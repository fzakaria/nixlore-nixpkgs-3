From: "Simon Jagoe" <simon@simonjagoe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Add grin package
Date: Sun, 08 Mar 2015 16:39:59 +0000
Message-ID: <6717.patch.02fdd3840081@nixpkgs.nixlore.dev>
In-Reply-To: <6717@nixpkgs.nixlore.dev>
References: <6717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6717/commits/02fdd3840081ffa9f3178a8ddd7ce72d505d3851
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/grin/default.nix           | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/grin/default.nix

diff --git a/pkgs/development/python-modules/grin/default.nix b/pkgs/development/python-modules/grin/default.nix
new file mode 100644
index 000000000000..63c40e86571e
--- /dev/null
+++ b/pkgs/development/python-modules/grin/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl, pythonPackages }:
+
+pythonPackages.buildPythonPackage rec {
+  name = "grin-1.2.1";
+  namePrefix = "";
+
+  src = fetchurl {
+    url = "https://pypi.python.org/packages/source/g/grin/${name}.tar.gz";
+    sha256 = "1swzwb17wibam8jszdv98h557hlx44pg6psv6rjz7i33qlxk0fdz";
+  };
+
+  buildInputs = with pythonPackages; [ nose ];
+  propagatedBuildInputs = with pythonPackages; [ argparse ];
+
+  meta = {
+    homepage = https://pypi.python.org/pypi/grin;
+    description = "A grep program configured the way I like it.";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a16121f2e933..3cec31f4b5a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4844,6 +4844,7 @@ let
     };
   };
 
+  grin = callPackage ../development/python-modules/grin { };
 
   gyp = buildPythonPackage rec {
     rev = "1977";
