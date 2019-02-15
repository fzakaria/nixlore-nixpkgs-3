From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.panflute: init at 1.11.2
Date: Fri, 15 Feb 2019 00:37:29 +0000
Message-ID: <55797.patch.7fe38c247e40@nixpkgs.nixlore.dev>
In-Reply-To: <55797@nixpkgs.nixlore.dev>
References: <55797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55797/commits/7fe38c247e406a6bd3911b3694595c57782fcc6e
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/panflute/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/python-packages.nix   |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/text/panflute/default.nix

diff --git a/pkgs/tools/text/panflute/default.nix b/pkgs/tools/text/panflute/default.nix
new file mode 100644
index 000000000000..caf70faaf5c7
--- /dev/null
+++ b/pkgs/tools/text/panflute/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, pythonAtLeast, isPy27, fetchPypi
+, pyyaml, future, click, shutilwhich }:
+
+buildPythonPackage rec {
+  pname = "panflute";
+  version = "1.11.2";
+
+  disabled = ! pythonAtLeast "3.5" && !isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ybkqqamz3cpxla6jxs7wrnfs4hplb2r4gmbp5qqwfmym1iqa4b1";
+  };
+
+  propagatedBuildInputs = [ pyyaml future click shutilwhich ];
+
+  meta = with lib; {
+    description = "Pythonic pandocfilters with extra helper functions";
+    homepage = http://scorreia.com/software/panflute/;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ leenaars ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3d97d66d8e3e..563c3c8fb08d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3193,6 +3193,8 @@ in {
 
   neuronpy = callPackage ../development/python-modules/neuronpy { };
 
+  panflute = callPackage ../tools/text/panflute { };
+
   pint = callPackage ../development/python-modules/pint { };
 
   pygal = callPackage ../development/python-modules/pygal { };
