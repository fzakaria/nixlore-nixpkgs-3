From: "Massimo Redaelli" <massimo@typish.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] pythonPackages.python-datemath: init at 1.4.7
Date: Thu, 02 May 2019 16:24:01 +0000
Message-ID: <60775.patch.4f64e253586e@nixpkgs.nixlore.dev>
In-Reply-To: <60775@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775/commits/4f64e253586e7c4412b27c7cdc857ecd64e31bf2
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-datemath/default.nix               | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-datemath/default.nix

diff --git a/pkgs/development/python-modules/python-datemath/default.nix b/pkgs/development/python-modules/python-datemath/default.nix
new file mode 100644
index 000000000000..346a96d39cd5
--- /dev/null
+++ b/pkgs/development/python-modules/python-datemath/default.nix
@@ -0,0 +1,19 @@
+{ buildPythonPackage, fetchPypi, lib, arrow }:
+
+buildPythonPackage rec {
+  pname = "python-datemath";
+  version = "1.4.7";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0v2cdsb9wixbhnlkmhb0p24xrf3h2phjwm2dcws4b5f9pd72hqd6";
+  };
+
+  propagatedBuildInputs = [ arrow ];
+
+  meta = with lib; {
+    description = "A python module to emulate the date math used in SOLR and Elasticsearch";
+    license = licenses.mit;
+    homepage = https://github.com/nickmaccarthy/python-datemath;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f46bb0babbd9..be07da404828 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3702,6 +3702,8 @@ in {
 
   python-jenkins = callPackage ../development/python-modules/python-jenkins { };
 
+  python-datemath = callPackage ../development/python-modules/python-datemath { };
+
   pystringtemplate = callPackage ../development/python-modules/stringtemplate { };
 
   pyviz-comms = callPackage ../development/python-modules/pyviz-comms { };
