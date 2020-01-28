From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.yq: init at 2.10.0
Date: Tue, 28 Jan 2020 09:59:53 +0000
Message-ID: <78696.patch.db5c5277aff0@nixpkgs.nixlore.dev>
In-Reply-To: <78696@nixpkgs.nixlore.dev>
References: <78696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78696/commits/db5c5277aff02ccb7aa58b2eac8f6e6e974a367b
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/yq/default.nix | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100755 pkgs/development/python-modules/yq/default.nix

diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
new file mode 100755
index 000000000000..82fd18589b0a
--- /dev/null
+++ b/pkgs/development/python-modules/yq/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, fetchPypi, argcomplete, pyyaml, setuptools, xmltodict }:
+
+buildPythonPackage rec {
+  pname = "yq";
+  version = "2.10.0";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "abaf2c0728f1c38dee852e976b0a6def5ab660d67430ee5af76b7a37072eba46";
+  };
+
+  propagatedBuildInputs = [ argcomplete pyyaml setuptools xmltodict ];
+  
+  # Test requires jq to be installed
+  doCheck = false;
+  
+  meta = with lib; {
+    description = "jq wrapper for YAML/XML documents";
+    homepage = "https://github.com/kislyuk/yq";
+    license = licenses.asl20;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df480391e13d..9558f7714fc4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6042,6 +6042,8 @@ in {
 
   yappi = callPackage ../development/python-modules/yappi { };
 
+  yq = callPackage ../development/python-modules/yq { };
+
   zbase32 = callPackage ../development/python-modules/zbase32 { };
 
   zdaemon = callPackage ../development/python-modules/zdaemon { };
