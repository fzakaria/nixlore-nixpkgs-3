From: "Massimo Redaelli" <massimo@typish.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] pythonPackages.sqlitedict: init at 1.6.0
Date: Thu, 02 May 2019 16:23:54 +0000
Message-ID: <60775.patch.b11d8a32d806@nixpkgs.nixlore.dev>
In-Reply-To: <60775@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775/commits/b11d8a32d806fb9847fc4078dbd137561ae6c428
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlitedict/default.nix     | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlitedict/default.nix

diff --git a/pkgs/development/python-modules/sqlitedict/default.nix b/pkgs/development/python-modules/sqlitedict/default.nix
new file mode 100644
index 000000000000..243153c038b0
--- /dev/null
+++ b/pkgs/development/python-modules/sqlitedict/default.nix
@@ -0,0 +1,25 @@
+{ buildPythonPackage, fetchPypi, lib, nose }:
+
+buildPythonPackage rec {
+  pname = "sqlitedict";
+  version = "1.6.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "096bh8pzqa3djbpb7p21hlgnd6a3yyfv4gj1ip3dwj267h36lga8";
+  };
+
+  checkInputs = [ nose ];
+  checkPhase = ''
+    rm -f -R tests/db/
+    mkdir -p tests/db
+    nosetests --cover-package=sqlitedict --verbosity=1 --cover-erase -l DEBUG
+  '';
+
+  meta = with lib; {
+    description = "Persistent dict in Python, backed up by sqlite3 and pickle, multithread-safe";
+    license = licenses.asl20;
+    homepage = https://github.com/RaRe-Technologies/sqlitedict;
+    maintainers = with maintainers; [ mredaelli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53dbeaf269c7..65b8a4767263 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4546,6 +4546,8 @@ in {
 
   sqlite3dbm = callPackage ../development/python-modules/sqlite3dbm { };
 
+  sqlitedict = callPackage ../development/python-modules/sqlitedict { };
+
   sqlobject = callPackage ../development/python-modules/sqlobject { };
 
   sqlmap = callPackage ../development/python-modules/sqlmap { };
