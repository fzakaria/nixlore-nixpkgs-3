From: "Klaas van Schelven" <klaas@vanschelven.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] google_cloud_core: init at 0.28.0
Date: Wed, 20 Dec 2017 12:26:00 +0000
Message-ID: <32890.patch.32e9d32be593@nixpkgs.nixlore.dev>
In-Reply-To: <32890@nixpkgs.nixlore.dev>
References: <32890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32890/commits/32e9d32be593ef4cc0a77acb03ee9d230ae19362
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google_cloud_core/default.nix             | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/google_cloud_core/default.nix

diff --git a/pkgs/development/python-modules/google_cloud_core/default.nix b/pkgs/development/python-modules/google_cloud_core/default.nix
new file mode 100644
index 000000000000..c0ccef3c9591
--- /dev/null
+++ b/pkgs/development/python-modules/google_cloud_core/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, google_api_core, grpcio, pytest, mock }:
+
+buildPythonPackage rec {
+  pname = "google-cloud-core";
+  version = "0.28.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1h8bx99ksla48zkb7bhkqy66b8prg49dp15alh851vzi9ii2zii7";
+  };
+
+  propagatedBuildInputs = [ google_api_core grpcio ];
+  checkInputs = [ pytest mock ];
+
+  checkPhase = ''
+    py.test
+  '';
+
+  meta = with stdenv.lib; {
+    description = "API Client library for Google Cloud: Core Helpers";
+    homepage = "https://github.com/GoogleCloudPlatform/google-cloud-python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ vanschelven ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60765cba2e43..1845510de19e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9099,6 +9099,8 @@ in {
 
   google_auth = callPackage ../development/python-modules/google_auth { };
 
+  google_cloud_core = callPackage ../development/python-modules/google_cloud_core { };
+
   grammalecte = callPackage ../development/python-modules/grammalecte { };
 
   greenlet = buildPythonPackage rec {
