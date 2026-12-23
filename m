From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/postfix: add whitespace support for submission parameters
Date: Wed, 23 Dec 2026 23:25:36 +0000
Message-ID: <606696.patch.b62d160e9960@nixpkgs.nixlore.dev>
In-Reply-To: <606696@nixpkgs.nixlore.dev>
References: <606696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606696/commits/b62d160e99608b489d042e802ffc86faffd76f38
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows passing arguments that contain whitespace by safely wrapping
them into long form.

(cherry picked from commit 333b6504859f8f709668de00dee25047cabf1d2f)
---
 nixos/modules/services/mail/postfix.nix | 26 ++++++++++++-------------
 nixos/tests/postfix.nix                 |  4 ++++
 2 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index cfc6a08895d1..586358f96d55 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -209,6 +209,17 @@ let
         ];
     };
 
+  mkMasterCfArgs =
+    options:
+    lib.concatLists (
+      lib.mapAttrsToList (opt: val: [
+        "-o"
+        # Use long form parameter syntax to protect whitespaces in parameter values
+        # per https://www.postfix.org/master.5.html
+        "{ ${opt} = ${val} }"
+      ]) options
+    );
+
   masterCfContent =
     let
 
@@ -1145,14 +1156,7 @@ in
             type = "inet";
             private = false;
             command = "smtpd";
-            args =
-              let
-                mkKeyVal = opt: val: [
-                  "-o"
-                  (opt + "=" + val)
-                ];
-              in
-              lib.concatLists (lib.mapAttrsToList mkKeyVal cfg.submissionOptions);
+            args = mkMasterCfArgs cfg.submissionOptions;
           };
         }
         // lib.optionalAttrs cfg.enableSmtp {
@@ -1178,10 +1182,6 @@ in
             command = "smtpd";
             args =
               let
-                mkKeyVal = opt: val: [
-                  "-o"
-                  (opt + "=" + val)
-                ];
                 adjustSmtpTlsSecurityLevel =
                   !(cfg.submissionsOptions ? smtpd_tls_security_level)
                   || cfg.submissionsOptions.smtpd_tls_security_level == "none"
@@ -1195,7 +1195,7 @@ in
                     smtpd_tls_security_level = "encrypt";
                   };
               in
-              lib.concatLists (lib.mapAttrsToList mkKeyVal submissionsOptions);
+              mkMasterCfArgs submissionsOptions;
           };
         };
       }
diff --git a/nixos/tests/postfix.nix b/nixos/tests/postfix.nix
index 4a20a99b28f6..0ea334bbee63 100644
--- a/nixos/tests/postfix.nix
+++ b/nixos/tests/postfix.nix
@@ -13,6 +13,9 @@ import ./make-test-python.nix {
         enable = true;
         enableSubmission = true;
         enableSubmissions = true;
+        mapFiles."sender_access" = builtins.toFile "postfix_sender_access" ''
+          @example.com REJECT 554 Domain blocked
+        '';
         settings.main = {
           smtp_tls_CAfile = "${certs.ca.cert}";
           smtpd_tls_chain_files = [
@@ -36,6 +39,7 @@ import ./make-test-python.nix {
         submissionsOptions = {
           smtpd_sasl_auth_enable = "yes";
           smtpd_client_restrictions = "permit";
+          smtpd_sender_restrictions = "check_sender_access hash:/var/lib/postfix/conf/sender_access";
           milter_macro_daemon_name = "ORIGINATING";
         };
       };
