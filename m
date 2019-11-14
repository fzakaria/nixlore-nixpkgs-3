From: =?utf-8?q?Jakub_Fi=C5=A1er?= <jakub@ufiseru.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackage.ovirt-engine-sdk: init at 4.3.3
Date: Thu, 14 Nov 2019 12:14:45 +0000
Message-ID: <73389.patch.6eb157a41b1a@nixpkgs.nixlore.dev>
In-Reply-To: <73389@nixpkgs.nixlore.dev>
References: <73389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73389/commits/6eb157a41b1ad934f66eaebb2ffbd20fdf6c47b5
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ovirt-engine-sdk/default.nix              | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/ovirt-engine-sdk/default.nix

diff --git a/pkgs/development/python-modules/ovirt-engine-sdk/default.nix b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
new file mode 100644
index 000000000000..b6d88fefabb7
--- /dev/null
+++ b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
@@ -0,0 +1,37 @@
+{ 
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pycurl,
+  six,
+  libxml2Python
+}:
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
+  doCheck = true;
+
+  propagatedBuildInputs = [ 
+    pycurl 
+    six 
+    libxml2Python
+  ];
+
+  prePatch = ''
+    substituteInPlace setup.py --replace "/usr/include/libxml2" "${lib.getDev libxml2Python}/include/libxml2"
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
index 061033f94196..6e68dcde3b5d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -834,6 +834,10 @@ in {
 
   outcome = callPackage ../development/python-modules/outcome {};
 
+  ovirt-engine-sdk = callPackage ../development/python-modules/ovirt-engine-sdk {
+    inherit (pkgs) libxml2Python;
+  };
+
   ovito = toPythonModule (pkgs.libsForQt5.callPackage ../development/python-modules/ovito {
       pythonPackages = self;
     });
