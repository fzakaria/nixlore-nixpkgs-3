From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.nbdev: init at 0.2.12
Date: Sat, 07 Mar 2020 17:35:53 +0000
Message-ID: <81999.patch.e7f584f8b856@nixpkgs.nixlore.dev>
In-Reply-To: <81999@nixpkgs.nixlore.dev>
References: <81999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81999/commits/e7f584f8b8561599983807736dd87f4cdbae4208
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nbdev/default.nix          | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/nbdev/default.nix

diff --git a/pkgs/development/python-modules/nbdev/default.nix b/pkgs/development/python-modules/nbdev/default.nix
new file mode 100644
index 000000000000..9588f58482e3
--- /dev/null
+++ b/pkgs/development/python-modules/nbdev/default.nix
@@ -0,0 +1,28 @@
+{ lib, fetchPypi, buildPythonPackage, isPy3k
+, nbformat, nbconvert, pyyaml, fastscript, packaging }:
+
+buildPythonPackage rec {
+  pname = "nbdev";
+  version = "0.2.12";
+  disabled = !isPy3k;
+
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version format;
+    sha256 = "0lp6f1z5l6lbbsi9fdgm10a942zjpj58l9g84w377fiaz3mn8yvn";
+
+    python = "py3";
+  };
+
+  propagatedBuildInputs = [
+    nbformat nbconvert pyyaml fastscript packaging
+  ];
+
+  meta = with lib; {
+    description = "Converting Jupyter Notebooks";
+    homepage = "https://nbdev.fast.ai";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ eadwu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d1b57494cec4..20ba7d7ed601 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4466,6 +4466,8 @@ in {
 
   nbconvert = callPackage ../development/python-modules/nbconvert { };
 
+  nbdev = callPackage ../development/python-modules/nbdev { };
+
   nbformat = if isPy3k then
     callPackage ../development/python-modules/nbformat { }
   else callPackage ../development/python-modules/nbformat/2.nix { };
