From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.paho-mqtt: 1.1 -> 1.4.0
Date: Mon, 15 Oct 2018 17:41:08 +0000
Message-ID: <48473.patch.f0e084938727@nixpkgs.nixlore.dev>
In-Reply-To: <48473@nixpkgs.nixlore.dev>
References: <48473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48473/commits/f0e084938727a40a405789d63f6cdc47fb644a30
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/paho-mqtt/default.nix      | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 19 +----------
 2 files changed, 35 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/development/python-modules/paho-mqtt/default.nix

diff --git a/pkgs/development/python-modules/paho-mqtt/default.nix b/pkgs/development/python-modules/paho-mqtt/default.nix
new file mode 100644
index 000000000000..9bbbe3c76665
--- /dev/null
+++ b/pkgs/development/python-modules/paho-mqtt/default.nix
@@ -0,0 +1,34 @@
+{ buildPythonPackage
+, lib
+, isPyPy
+, isPy27
+, fetchFromGitHub
+, pylama
+, pytest
+, pytestrunner
+, mock
+}:
+buildPythonPackage rec {
+  name = "paho-mqtt-${version}";
+  version = "1.4.0";
+
+  disabled = isPyPy;
+
+  # fetch from GitHub so we can run the tests
+  src = fetchFromGitHub {
+    owner = "eclipse";
+    repo = "paho.mqtt.python";
+    rev = "v${version}";
+    sha256 = "1xg9ppz2lqacd9prsrx93q2wfkjjyla03xlfw74aj1alz9ki5hrs";
+  };
+
+  buildInputs = [ pylama ];
+  checkInputs = [ pytest pytestrunner ] ++ lib.optional isPy27 mock;
+
+  meta = with lib; {
+    homepage = "https://eclipse.org/paho/";
+    description = "mqtt library for machine to machine and internet of things";
+    license = licenses.epl10;
+    maintainers = with maintainers; [ mog ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4c66fd52d43b..6ec5ff31362d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8844,24 +8844,7 @@ in {
 
   bottleneck = callPackage ../development/python-modules/bottleneck { };
 
-  paho-mqtt = buildPythonPackage rec {
-    name = "paho-mqtt-${version}";
-    version = "1.1";
-
-    disabled = isPyPy;
-
-    src = pkgs.fetchurl {
-        url = "mirror://pypi/p/paho-mqtt/${name}.tar.gz";
-        sha256 = "07i6k9mw66kgbvjgsrcsd2sjji9ckym50dcxnmhjqfkfzsg64yhg";
-    };
-
-    meta = {
-      homepage = "https://eclipse.org/paho/";
-      description = "mqtt library for machine to machine and internet of things";
-      license = licenses.epl10;
-      maintainers = with maintainers; [ mog ];
-    };
-  };
+  paho-mqtt = callPackage ../development/python-modules/paho-mqtt { };
 
   pamqp = buildPythonPackage rec {
     version = "1.6.1";
