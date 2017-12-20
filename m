From: "Klaas van Schelven" <klaas@vanschelven.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] googleapis_common_protos: init at version 1.5.3
Date: Wed, 20 Dec 2017 12:25:56 +0000
Message-ID: <32890.patch.9cf561a90e3e@nixpkgs.nixlore.dev>
In-Reply-To: <32890@nixpkgs.nixlore.dev>
References: <32890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32890/commits/9cf561a90e3eeb1ce0e51267542350376a9f7501
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../googleapis_common_protos/default.nix      | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/googleapis_common_protos/default.nix

diff --git a/pkgs/development/python-modules/googleapis_common_protos/default.nix b/pkgs/development/python-modules/googleapis_common_protos/default.nix
new file mode 100644
index 000000000000..28e84f4846e7
--- /dev/null
+++ b/pkgs/development/python-modules/googleapis_common_protos/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, protobuf, pytest }:
+
+buildPythonPackage rec {
+  pname = "googleapis-common-protos";
+  version = "1.5.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1whfjl44gy15ha6palpwa2m0xi36dsvpaz8vw0cvb2k2lbdfsxf0";
+  };
+
+  propagatedBuildInputs = [ protobuf ];
+  checkInputs = [ pytest ];
+
+  doCheck = false;  # there are no tests
+
+  meta = with stdenv.lib; {
+    description = "Common protobufs used in Google APIs";
+    homepage = "https://github.com/googleapis/googleapis";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ vanschelven ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b1a8fca5c439..b7db812ea3d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9045,6 +9045,8 @@ in {
     propagatedBuildInputs = with self; [ oauth2client gdata simplejson httplib2 keyring six rsa ];
   };
 
+  googleapis_common_protos = callPackage ../development/python-modules/googleapis_common_protos { };
+
   google_api_python_client = buildPythonPackage rec {
     name = "google-api-python-client-${version}";
     version = "1.5.1";
