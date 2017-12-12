From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/39] neutron-lib: init at 1.11.0
Date: Tue, 12 Dec 2017 15:18:09 +0000
Message-ID: <32602.patch.6116700d4883@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/6116700d488372e81cea308e5f5a2ac5eddc82c6
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/neutron-lib/default.nix    | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/neutron-lib/default.nix

diff --git a/pkgs/development/python-modules/neutron-lib/default.nix b/pkgs/development/python-modules/neutron-lib/default.nix
new file mode 100644
index 000000000000..fe11effe082a
--- /dev/null
+++ b/pkgs/development/python-modules/neutron-lib/default.nix
@@ -0,0 +1,58 @@
+{ lib, fetchPypi, buildPythonPackage
+, webob
+, oslo-utils
+, oslo-service
+, oslo-serialization
+, oslo-policy
+, oslo-messaging
+, oslo-log
+, oslo-i18n
+, oslo-db
+, oslo-context
+, oslo-config
+, oslo-concurrency
+, stevedore
+, debtcollector
+, sqlalchemy
+, pbr
+}:
+
+buildPythonPackage rec {
+  pname = "neutron-lib";
+  version = "1.11.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1r4f5hpbhickggmy5m1i7q0hcpzjz2bj5cj351g74jghyj21rp0f";
+  };
+
+  propagatedBuildInputs = [
+    webob
+    oslo-utils
+    oslo-service
+    oslo-serialization
+    oslo-policy
+    oslo-messaging
+    oslo-log
+    oslo-i18n
+    oslo-db
+    oslo-context
+    oslo-config
+    oslo-concurrency
+    stevedore
+    debtcollector
+    sqlalchemy
+    pbr
+  ];
+
+  checkInputs = [
+    
+  ];
+
+  meta = with lib; {
+    description = "Neutron shared routines and utilities";
+    homepage = "https://docs.openstack.org/neutron-lib/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5b5f4854e350..49b174ca8197 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12760,6 +12760,8 @@ in {
 
   bandit = callPackage ../development/python-modules/bandit { };
 
+  neutron-lib = callPackage ../development/python-modules/neutron-lib {};
+
   oslo-serialization = buildPythonPackage rec {
     pname = "oslo.serialization";
     version = "2.20.0";
