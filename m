From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyschedule: init at 0.2.17
Date: Mon, 19 Mar 2018 11:53:43 +0000
Message-ID: <37371.patch.24aaff5992dd@nixpkgs.nixlore.dev>
In-Reply-To: <37371@nixpkgs.nixlore.dev>
References: <37371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37371/commits/24aaff5992dd0565118304d6a4a0763732f89d50
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyschedule/default.nix     | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyschedule/default.nix

diff --git a/pkgs/development/python-modules/pyschedule/default.nix b/pkgs/development/python-modules/pyschedule/default.nix
new file mode 100644
index 000000000000..667ddb07f5b6
--- /dev/null
+++ b/pkgs/development/python-modules/pyschedule/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pulp
+}:
+
+buildPythonPackage rec {
+  pname = "pyschedule";
+  version = "0.2.17";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0mlcmz1cm9yixlvh1d1c6c91j48hhcmbxf8cacqqh7dmgi7pmrs9";
+  };
+
+  propagatedBuildInputs = [ pulp ];
+
+  meta = with lib; {
+    homepage    = https://github.com/timnon/pyschedule;
+    description = "resource-constrained scheduling in python";
+    license     = licenses.asl20;
+    maintainers = with maintainers; [ ericsagnes ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 67a088731fe3..c5cf0c42477c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -368,6 +368,8 @@ in {
 
   pyscard = callPackage ../development/python-modules/pyscard { inherit (pkgs.darwin.apple_sdk.frameworks) PCSC; };
 
+  pyschedule = callPackage ../development/python-modules/pyschedule { };
+
   pyside = callPackage ../development/python-modules/pyside { };
 
   pysideShiboken = callPackage ../development/python-modules/pyside/shiboken.nix {
