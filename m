From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/39] oslo-messaging: 2.7.0 -> 5.34.1
Date: Tue, 12 Dec 2017 15:18:11 +0000
Message-ID: <32602.patch.06569fc9cd77@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/06569fc9cd7785031a32f86c1e3ad689734d7b75
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-messaging/default.nix | 94 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 27 +-----
 2 files changed, 95 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/python-modules/oslo-messaging/default.nix

diff --git a/pkgs/development/python-modules/oslo-messaging/default.nix b/pkgs/development/python-modules/oslo-messaging/default.nix
new file mode 100644
index 000000000000..8051c91aec9f
--- /dev/null
+++ b/pkgs/development/python-modules/oslo-messaging/default.nix
@@ -0,0 +1,94 @@
+{ lib, fetchPypi, buildPythonPackage
+# buildInputs
+, futures
+, oslo-middleware
+, tenacity
+, pika-pool
+, pika
+, kombu
+, amqp
+, pyyaml
+, webob
+, cachetools
+, six
+, monotonic
+, debtcollector
+, stevedore
+, oslo-i18n
+, oslo-service
+, oslo-serialization
+, oslo-utils
+, oslo-log
+, oslo-config
+, futurist
+, pbr
+, jinja2
+# checkInputs
+, oslotest
+, mock
+, mox3
+, subunit
+, testtools
+, testscenarios
+, testrepository
+, fixtures
+, oslosphinx
+}:
+
+buildPythonPackage rec {
+  pname = "oslo.messaging";
+  version = "5.34.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0jd96g5zic6dr67rlnqhf0ngcbi0jxc3qgbdfxarnh1k6w8qb9f5";
+  };
+
+  propagatedBuildInputs = [
+    futures
+    oslo-middleware
+    tenacity
+    pika-pool
+    pika
+    kombu
+    amqp
+    pyyaml
+    webob
+    cachetools
+    six
+    monotonic
+    debtcollector
+    stevedore
+    oslo-i18n
+    oslo-service
+    oslo-serialization
+    oslo-utils
+    oslo-log
+    oslo-config
+    futurist
+    pbr
+    jinja2
+  ];
+
+  # socket.getprotobyname('tcp') due to greenlet
+  doCheck = false;
+
+  checkInputs = [
+    oslotest
+    mock
+    mox3
+    subunit
+    testtools
+    testscenarios
+    testrepository
+    fixtures
+    oslosphinx
+  ];
+
+  meta = with lib; {
+    description = "Oslo Messaging API";
+    homepage = "https://docs.openstack.org/oslo.messaging/latest/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d35774a4a5f..da0b751a8a20 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12864,32 +12864,7 @@ in {
      doCheck = false;
    };
 
-  oslo-messaging = buildPythonPackage rec {
-    name = "oslo.messaging-${version}";
-    version = "2.7.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/o/oslo.messaging/${name}.tar.gz";
-      sha256 = "1af7l4ri3xfjcnjp2yhngz34h3ls00yyj1x8i64dxb86ryy43kd1";
-    };
-
-    propagatedBuildInputs = with self; [
-      pbr oslo-config oslo-context oslo-log oslo-utils oslo-serialization
-      oslo-i18n stevedore six eventlet greenlet webob pyyaml kombu_3 trollius
-      aioeventlet cachetools_1 oslo-middleware futurist redis oslo-service
-      eventlet pyzmq
-    ];
-
-    buildInputs = with self; [
-      oslotest mock mox3 subunit testtools testscenarios testrepository
-      fixtures oslosphinx
-    ];
-
-    preBuild = ''
-      # transient failure https://bugs.launchpad.net/oslo.messaging/+bug/1510481
-      sed -i 's/test_send_receive/noop/' oslo_messaging/tests/drivers/test_impl_rabbit.py
-    '';
-  };
+  oslo-messaging = callPackage ../development/python-modules/oslo-messaging {};
 
   os-brick = buildPythonPackage rec {
    name = "os-brick-${version}";
