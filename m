From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postfix: add whitespace support for submission parameters
Date: Mon, 21 Dec 2026 00:53:48 +0000
Message-ID: <605285.patch.6e781725f00d@nixpkgs.nixlore.dev>
In-Reply-To: <605285@nixpkgs.nixlore.dev>
References: <605285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605285/commits/6e781725f00db80a1edc772623a83d5db1a03485
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221005348._pGZeHooZrQfsO8W5E6uKnKucJAdFylxCIjQsDuHd00@z>

This allows passing arguments that contain whitespace by safely wrapping
them into long form.
---
 nixos/modules/services/mail/postfix.nix | 40 +++++++++++++++++--------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index cfc6a08895d1..1db741a404cb 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -209,6 +209,31 @@ let
         ];
     };
 
+  mkMasterCfArgs =
+    options:
+    let
+      mkKeyVal = opt: val: [
+        "-o"
+        (
+          # Use long form parameter syntax to protect whitespaces in parameter values
+          # per https://www.postfix.org/master.5.html
+          if
+            lib.any (ws: lib.hasInfix ws val) [
+              # master_blanks = CHARS_SPACE = " \t\r\n"
+              " "
+              "\t"
+              "\n"
+              "\r"
+            ]
+          then
+            "{ ${opt} = ${val} }"
+          else
+            "${opt}=${val}"
+        )
+      ];
+    in
+    lib.concatLists (lib.mapAttrsToList mkKeyVal options);
+
   masterCfContent =
     let
 
@@ -1145,14 +1170,7 @@ in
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
@@ -1178,10 +1196,6 @@ in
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
@@ -1195,7 +1209,7 @@ in
                     smtpd_tls_security_level = "encrypt";
                   };
               in
-              lib.concatLists (lib.mapAttrsToList mkKeyVal submissionsOptions);
+              mkMasterCfArgs submissionsOptions;
           };
         };
       }
