From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.dash-daq: init at 0.3.3
Date: Tue, 28 Jan 2020 10:00:31 +0000
Message-ID: <78698.patch.3a96e0f92cc6@nixpkgs.nixlore.dev>
In-Reply-To: <78698@nixpkgs.nixlore.dev>
References: <78698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78698/commits/3a96e0f92cc6720d37d3eac4982c4ffbe221cbbd
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dash-daq/default.nix       | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100755 pkgs/development/python-modules/dash-daq/default.nix

diff --git a/pkgs/development/python-modules/dash-daq/default.nix b/pkgs/development/python-modules/dash-daq/default.nix
new file mode 100755
index 000000000000..ebc6cba8e360
--- /dev/null
+++ b/pkgs/development/python-modules/dash-daq/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, dash
+}:
+
+buildPythonPackage rec {
+  pname = "dash_daq";
+  version = "0.3.3";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8370e6624c2b2dd8c53ed8af9a5a376d4b4a8bb4eb4899b57ae8e55fdb8bad8f";
+  };
+  
+  propagatedBuildInputs = [ dash ];
+  
+  # No tests in archive
+  doCheck = false;
+  
+  meta = with lib; {
+    description = "DAQ components for Dash";
+    homepage = "http://github.com/plotly/dash-daq";
+    license = licenses.mit;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a93212d0c1f..21811d4558ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2460,6 +2460,8 @@ in {
 
   dash-core-components = callPackage ../development/python-modules/dash-core-components { };
 
+  dash-daq = callPackage ../development/python-modules/dash-daq { };
+
   dash-html-components = callPackage ../development/python-modules/dash-html-components { };
 
   dash-renderer = callPackage ../development/python-modules/dash-renderer { };
