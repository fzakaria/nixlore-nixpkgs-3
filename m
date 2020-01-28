From: "Mohammed Kamal" <xfoxawy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] add Sendgrid python lib 6.1.1
Date: Tue, 28 Jan 2020 01:00:50 +0000
Message-ID: <78649.patch.45ba5227c2ba@nixpkgs.nixlore.dev>
In-Reply-To: <78649@nixpkgs.nixlore.dev>
References: <78649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78649/commits/45ba5227c2bacd9921556625cf274c0f58103973
X-GitHub-Login: xfoxawy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-http-client/default.nix            | 22 ++++++++++++
 .../python-modules/sendgrid/default.nix       | 32 +++++++++++++++++
 .../sendgrid/helpers/inbound/config.yml       | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 4 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-http-client/default.nix
 create mode 100644 pkgs/development/python-modules/sendgrid/default.nix
 create mode 100644 pkgs/development/python-modules/sendgrid/sendgrid/helpers/inbound/config.yml

diff --git a/pkgs/development/python-modules/python-http-client/default.nix b/pkgs/development/python-modules/python-http-client/default.nix
new file mode 100644
index 000000000000..fac3fe3229ab
--- /dev/null
+++ b/pkgs/development/python-modules/python-http-client/default.nix
@@ -0,0 +1,22 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, mock
+}:
+ 
+buildPythonPackage rec {
+  pname = "python_http_client";
+  version = "3.2.4"; 
+ 
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ncsvhb6sms2ahr737jmz1gq9ppn8yprj9v1awlnh8ylqg2scnq2";
+  };
+ 
+ propagatedBuildInputs = [ mock ];
+ 
+  meta = with lib; {
+    description = "Twilio SendGrid Quickly and easily access any RESTful or RESTful-like API.";
+    homepage = https://pypi.org/project/python-http-client/;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/python-modules/sendgrid/default.nix b/pkgs/development/python-modules/sendgrid/default.nix
new file mode 100644
index 000000000000..732395964bf0
--- /dev/null
+++ b/pkgs/development/python-modules/sendgrid/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, flask
+, pyyaml
+, python-http-client
+, six
+, pytest
+, mock
+, codecov
+, coverage
+,fetchurl
+}:
+ 
+buildPythonPackage rec {
+  pname = "sendgrid";
+  version = "6.1.1"; 
+ 
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "5ad98598c13b8cf5545d20f6fb6ecf967a08b48e3e175affabd82cfc71522d01";
+  };
+
+  doCheck = false; # fails due to missing file sendgrid/helpers/inbound/config.yml, https://github.com/sendgrid/sendgrid-python/issues/868
+ 
+ propagatedBuildInputs = [ flask pyyaml six pytest mock codecov coverage python-http-client];
+ 
+  meta = with lib; {
+    description = "Twilio SendGrid library for Python";
+    homepage = https://pypi.org/project/sendgrid/;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/python-modules/sendgrid/sendgrid/helpers/inbound/config.yml b/pkgs/development/python-modules/sendgrid/sendgrid/helpers/inbound/config.yml
new file mode 100644
index 000000000000..db870d53a406
--- /dev/null
+++ b/pkgs/development/python-modules/sendgrid/sendgrid/helpers/inbound/config.yml
@@ -0,0 +1,34 @@
+# Incoming Parse endpoint
+endpoint: '/inbound'
+
+# Port to listen on
+port: 5000
+
+# Flask debug mode
+# Set this to False in production
+# Reference: http://flask.pocoo.org/docs/0.11/api/#flask.Flask.run
+debug_mode: True
+
+# List all Incoming Parse fields you would like parsed
+# Reference: https://sendgrid.com/docs/Classroom/Basics/Inbound_Parse_Webhook/setting_up_the_inbound_parse_webhook.html
+keys:
+ - from
+ - attachments
+ - headers
+ - text
+ - envelope
+ - to
+ - html
+ - sender_ip
+ - attachment-info
+ - subject
+ - dkim
+ - SPF
+ - charsets
+ - content-ids
+ - spam_report
+ - spam_score
+ - email
+
+# URL that the sender will POST to
+host: 'http://127.0.0.1:5000/inbound'
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed66a20db53d..70fe06c309bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4918,6 +4918,8 @@ in {
     doCheck = false;
   });
 
+  python-http-client = callPackage ../development/python-modules/python-http-client {};
+
   rabbitpy = callPackage ../development/python-modules/rabbitpy { };
 
   rasterio = callPackage ../development/python-modules/rasterio {
@@ -6225,6 +6227,8 @@ in {
 
   send2trash = callPackage ../development/python-modules/send2trash { };
 
+  sendgrid = callPackage ../development/python-modules/sendgrid {};
+
   sigtools = callPackage ../development/python-modules/sigtools { };
 
   annoy = callPackage ../development/python-modules/annoy { };
