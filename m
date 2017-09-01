From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] guessit_2_0: init at 2.0.4
Date: Fri, 01 Sep 2017 16:40:05 +0000
Message-ID: <28858.patch.aa4a5fcc5f38@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/aa4a5fcc5f380b5f538525c6fd82e908c38b04fa
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/guessit/2_0.nix            | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/guessit/2_0.nix

diff --git a/pkgs/development/python-modules/guessit/2_0.nix b/pkgs/development/python-modules/guessit/2_0.nix
new file mode 100644
index 000000000000..b27a0eead67b
--- /dev/null
+++ b/pkgs/development/python-modules/guessit/2_0.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestrunner
+, dateutil
+, babelfish
+, rebulk_0_8
+}:
+
+buildPythonPackage rec {
+  pname = "guessit";
+  version = "2.0.4";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1cfcgb0px6i9jl8nwkx8j06j4y6p5975a9pfmd8lcacwr8gy4wjg";
+  };
+
+  # Tests require more packages.
+  doCheck = false;
+  buildInputs = [ pytestrunner ];
+  propagatedBuildInputs = [
+    dateutil babelfish rebulk_0_8
+  ];
+
+  meta = {
+    homepage = http://pypi.python.org/pypi/guessit;
+    license = lib.licenses.lgpl3;
+    description = "A library for guessing information from video files";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e90583897416..ade677a0713d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10741,6 +10741,7 @@ in {
   };
 
   guessit = callPackage ../development/python-modules/guessit { };
+  guessit_2_0 = callPackage ../development/python-modules/guessit/2_0.nix {};
 
   rebulk = callPackage ../development/python-modules/rebulk { };
 
