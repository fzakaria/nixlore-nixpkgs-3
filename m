From: =?utf-8?q?Jakub_Fi=C5=A1er?= <jakub@ufiseru.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackage.ovirt-engine-sdk: init at 4.3.3
Date: Thu, 14 Nov 2019 00:18:01 +0000
Message-ID: <73372.patch.cea6e165cbd8@nixpkgs.nixlore.dev>
In-Reply-To: <73372@nixpkgs.nixlore.dev>
References: <73372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73372/commits/cea6e165cbd813dc08f5ff7e710cb1c9a42a7816
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ovirt-engine-sdk/default.nix              | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/ovirt-engine-sdk/default.nix

diff --git a/pkgs/development/python-modules/ovirt-engine-sdk/default.nix b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
new file mode 100644
index 000000000000..aa7f99aa23e8
--- /dev/null
+++ b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildPythonPackage, fetchPypi, pkgs }:
+
+buildPythonPackage rec {
+  pname = "ovirt-engine-sdk-python";
+  version = "4.3.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0hz7rcz7l391n8ixcwvqw3iq5bx26fk9l5c6xxymv036zm3r9pnh";
+  };
+
+  doCheck = false;
+
+  buildInputs = with pkgs.python37Packages; [ 
+    pycurl 
+    six 
+    enum34
+    pkgs.libxml2
+  ];
+
+  prePatch = ''
+    substituteInPlace setup.py --replace "/usr/include/libxml2" "${pkgs.libxml2.dev}/include/libxml2"
+  '';
+
+  meta = with lib; {
+    homepage = https://github.com/oVirt/ovirt-engine-sdk/;
+    description = "The oVirt Python-SDK is a software development kit for the oVirt engine API";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cptMikky ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 061033f94196..e1882b9b6e29 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -834,6 +834,8 @@ in {
 
   outcome = callPackage ../development/python-modules/outcome {};
 
+  ovirt-engine-sdk = callPackage ../development/python-modules/ovirt-engine-sdk {};
+
   ovito = toPythonModule (pkgs.libsForQt5.callPackage ../development/python-modules/ovito {
       pythonPackages = self;
     });
