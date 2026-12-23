From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/postfix: drop submission tls security level hack
Date: Wed, 23 Dec 2026 23:25:37 +0000
Message-ID: <606696.patch.626e7e204320@nixpkgs.nixlore.dev>
In-Reply-To: <606696@nixpkgs.nixlore.dev>
References: <606696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606696/commits/626e7e2043203c2b7b4f59afee7bb5b2db58ccd5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `smtpd_tls_security_level` parameter is ignored with
`smtpd_tls_wrappermode = "yes"`.

(cherry picked from commit dbfeb99a0849c6c3970d94c5817255fc235a07b2)
---
 nixos/modules/services/mail/postfix.nix       | 25 +++--------
 nixos/tests/all-tests.nix                     |  3 --
 ...postfix-raise-smtpd-tls-security-level.nix | 45 -------------------
 pkgs/by-name/po/postfix/package.nix           |  2 +-
 4 files changed, 7 insertions(+), 68 deletions(-)
 delete mode 100644 nixos/tests/postfix-raise-smtpd-tls-security-level.nix

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index 586358f96d55..af35db36d59d 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -451,9 +451,6 @@ in
         description = ''
           Options for the submission config via smtps in master.cf.
 
-          smtpd_tls_security_level will be set to encrypt, if it is missing
-          or has one of the values "may" or "none".
-
           smtpd_tls_wrappermode with value "yes" will be added automatically.
         '';
       };
@@ -1180,22 +1177,12 @@ in
             type = "inet";
             private = false;
             command = "smtpd";
-            args =
-              let
-                adjustSmtpTlsSecurityLevel =
-                  !(cfg.submissionsOptions ? smtpd_tls_security_level)
-                  || cfg.submissionsOptions.smtpd_tls_security_level == "none"
-                  || cfg.submissionsOptions.smtpd_tls_security_level == "may";
-                submissionsOptions =
-                  cfg.submissionsOptions
-                  // {
-                    smtpd_tls_wrappermode = "yes";
-                  }
-                  // lib.optionalAttrs adjustSmtpTlsSecurityLevel {
-                    smtpd_tls_security_level = "encrypt";
-                  };
-              in
-              mkMasterCfArgs submissionsOptions;
+            args = mkMasterCfArgs (
+              cfg.submissionsOptions
+              // {
+                smtpd_tls_wrappermode = "yes";
+              }
+            );
           };
         };
       }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 986726776470..cb0422d0c14d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1525,9 +1525,6 @@ in
   portunus = runTest ./portunus.nix;
   porxie = runTest ./porxie.nix;
   postfix = handleTest ./postfix.nix { };
-  postfix-raise-smtpd-tls-security-level =
-    handleTest ./postfix-raise-smtpd-tls-security-level.nix
-      { };
   postfix-tlspol = runTest ./postfix-tlspol.nix;
   postgres-websockets = runTest ./postgres-websockets.nix;
   postgresql = import ./postgresql {
diff --git a/nixos/tests/postfix-raise-smtpd-tls-security-level.nix b/nixos/tests/postfix-raise-smtpd-tls-security-level.nix
deleted file mode 100644
index e9366f96f878..000000000000
--- a/nixos/tests/postfix-raise-smtpd-tls-security-level.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-import ./make-test-python.nix {
-  name = "postfix";
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      imports = [ common/user-account.nix ];
-      services.postfix = {
-        enable = true;
-        enableSubmissions = true;
-        submissionsOptions = {
-          smtpd_tls_security_level = "none";
-        };
-      };
-
-      environment.systemPackages =
-        let
-          checkConfig = pkgs.writeScriptBin "check-config" ''
-            #!${pkgs.python3.interpreter}
-            import sys
-
-            state = 1
-            success = False
-
-            with open("/etc/postfix/master.cf") as masterCf:
-              for line in masterCf:
-                if state == 1 and line.startswith("submissions"):
-                  state = 2
-                elif state == 2 and line.startswith(" ") and "smtpd_tls_security_level=encrypt" in line:
-                  success = True
-                elif state == 2 and not line.startswith(" "):
-                  state == 3
-            if not success:
-              sys.exit(1)
-          '';
-
-        in
-        [ checkConfig ];
-    };
-
-  testScript = ''
-    machine.wait_for_unit("postfix.service")
-    machine.succeed("check-config")
-  '';
-}
diff --git a/pkgs/by-name/po/postfix/package.nix b/pkgs/by-name/po/postfix/package.nix
index b1daae5eb1d7..3f94fdefa627 100644
--- a/pkgs/by-name/po/postfix/package.nix
+++ b/pkgs/by-name/po/postfix/package.nix
@@ -191,7 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    tests = { inherit (nixosTests) postfix postfix-raise-smtpd-tls-security-level; };
+    tests = { inherit (nixosTests) postfix; };
 
     updateScript = ./update.sh;
   };
