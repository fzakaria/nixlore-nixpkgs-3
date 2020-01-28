From: "Mohammed Kamal" <xfoxawy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] address reviewers comments
Date: Tue, 28 Jan 2020 01:00:52 +0000
Message-ID: <78649.patch.d65fdc7dac74@nixpkgs.nixlore.dev>
In-Reply-To: <78649@nixpkgs.nixlore.dev>
References: <78649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78649/commits/d65fdc7dac74c799c34d48ef4587a637402482aa
X-GitHub-Login: xfoxawy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 +++
 .../python-modules/sendgrid/default.nix       |  2 +-
 .../sendgrid/helpers/inbound/config.yml       | 34 -------------------
 3 files changed, 6 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/development/python-modules/sendgrid/sendgrid/helpers/inbound/config.yml

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08db4549733d..b12df2169caa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7522,6 +7522,11 @@
     githubId = 5121426;
     name = "Albert Safin";
   };
+  xfoxawy = {
+    email = "xfoxawy@gmail.com";
+    github = "xfoxawy";
+    name = "Mohammed Kamal";
+  }
   y0no = {
     email = "y0no@y0no.fr";
     github = "y0no";
diff --git a/pkgs/development/python-modules/sendgrid/default.nix b/pkgs/development/python-modules/sendgrid/default.nix
index 65193036b877..b378b27d0307 100644
--- a/pkgs/development/python-modules/sendgrid/default.nix
+++ b/pkgs/development/python-modules/sendgrid/default.nix
@@ -9,7 +9,7 @@
 , mock
 , codecov
 , coverage
-,fetchurl
+, fetchurl
 }:
  
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/sendgrid/sendgrid/helpers/inbound/config.yml b/pkgs/development/python-modules/sendgrid/sendgrid/helpers/inbound/config.yml
deleted file mode 100644
index db870d53a406..000000000000
--- a/pkgs/development/python-modules/sendgrid/sendgrid/helpers/inbound/config.yml
+++ /dev/null
@@ -1,34 +0,0 @@
-# Incoming Parse endpoint
-endpoint: '/inbound'
-
-# Port to listen on
-port: 5000
-
-# Flask debug mode
-# Set this to False in production
-# Reference: http://flask.pocoo.org/docs/0.11/api/#flask.Flask.run
-debug_mode: True
-
-# List all Incoming Parse fields you would like parsed
-# Reference: https://sendgrid.com/docs/Classroom/Basics/Inbound_Parse_Webhook/setting_up_the_inbound_parse_webhook.html
-keys:
- - from
- - attachments
- - headers
- - text
- - envelope
- - to
- - html
- - sender_ip
- - attachment-info
- - subject
- - dkim
- - SPF
- - charsets
- - content-ids
- - spam_report
- - spam_score
- - email
-
-# URL that the sender will POST to
-host: 'http://127.0.0.1:5000/inbound'
\ No newline at end of file
