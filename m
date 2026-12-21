From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/postfix-raise-smtpd-tls-security-level: fix with longform args
Date: Mon, 21 Dec 2026 00:53:49 +0000
Message-ID: <605285.patch.53950227c092@nixpkgs.nixlore.dev>
In-Reply-To: <605285@nixpkgs.nixlore.dev>
References: <605285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605285/commits/53950227c092621e96de7026e103dc230b410cd9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  4 +-
 ...postfix-raise-smtpd-tls-security-level.nix | 47 ++++---------------
 2 files changed, 11 insertions(+), 40 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7b784a585193..be83260bc6b8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1539,9 +1539,7 @@ in
   portunus = runTest ./portunus.nix;
   porxie = runTest ./porxie.nix;
   postfix = handleTest ./postfix.nix { };
-  postfix-raise-smtpd-tls-security-level =
-    handleTest ./postfix-raise-smtpd-tls-security-level.nix
-      { };
+  postfix-raise-smtpd-tls-security-level = runTest ./postfix-raise-smtpd-tls-security-level.nix;
   postfix-tlspol = runTest ./postfix-tlspol.nix;
   postgres-websockets = runTest ./postgres-websockets.nix;
   postgresql = import ./postgresql {
diff --git a/nixos/tests/postfix-raise-smtpd-tls-security-level.nix b/nixos/tests/postfix-raise-smtpd-tls-security-level.nix
index e9366f96f878..909f35b2ba97 100644
--- a/nixos/tests/postfix-raise-smtpd-tls-security-level.nix
+++ b/nixos/tests/postfix-raise-smtpd-tls-security-level.nix
@@ -1,45 +1,18 @@
-import ./make-test-python.nix {
-  name = "postfix";
+{
+  name = "postfix-raise-submission-security-level";
 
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
+  nodes.machine = {
+    services.postfix = {
+      enable = true;
+      enableSubmissions = true;
+      submissionsOptions = {
+        smtpd_tls_security_level = "none";
       };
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
     };
+  };
 
   testScript = ''
     machine.wait_for_unit("postfix.service")
-    machine.succeed("check-config")
+    machine.succeed("postconf -P submissions/inet/smtpd_tls_security_level | grep -q encrypt")
   '';
 }
