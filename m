From: "Alex Dehnert" <adehnert@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utils.genJqSecretsReplacement: Allow naming credentials
Date: Fri, 18 Dec 2026 19:03:02 +0000
Message-ID: <604352.patch.6e0406302d2a@nixpkgs.nixlore.dev>
In-Reply-To: <604352@nixpkgs.nixlore.dev>
References: <604352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604352/commits/6e0406302d2a1a483dcde188b9db50a3fb39cefb
X-GitHub-Login: dehnert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new `credential` option to `genJqSecretsReplacement`. If
set, it specifies the name of the systemd credential that is used. When
loading from a *file*, this is merely aesthetic. However, systemd also
supports loading credentials from a socket (see `LoadCredential=` in
systemd.exec(5)), in which case the credential name (and requesting
unit) is passed to the service listening on the socket. This option
therefore facilitates fetching secrets from some form of secret manager
service, by letting the admin specify a credential name that the secret
manager is expecting to provide.

As part of this, refactors the `credentials` output to also be populated
using `credentialTag`. `credentialTag` was used to find the credential
in the script, and therefore needed to match the `credentials` output
already. The implementation was identical except for using `secretsRaw`
instead of `secrets`, but those two attrsets appear to be identical
except for possibly the `quote` attribute, which `credentialTag` doesn't
change, so this change shouldn't impact behavior and makes the code more
robust to future changes to `credentialTag`.
---
 nixos/lib/utils.nix                           | 23 +++++---
 nixos/tests/utils/genJqSecretsReplacement.nix | 53 +++++++++++++++++++
 2 files changed, 70 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 224d7ad90330..12243524450d 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -344,7 +344,8 @@ let
         }
 
       The attribute set { _secret = "/path/to/secret"; } can contain extra
-      options, currently it accepts the `quote = true|false` option.
+      options, currently it accepts the `quote = true|false` and `credential =
+      <string>` options.
 
       If `quote = true` (default behavior), the content of the secret file will
       be quoted as a string and embedded.  Otherwise, if `quote = false`, the
@@ -394,6 +395,17 @@ let
             }
           ]
         }
+
+        The `credential` option (if set) specifies the name of the systemd
+        credential that is used. It is ineffective if `loadCredential` is false
+        (since no systemd credentials are used). When loading from a *file*,
+        this is merely aesthetic. However, systemd also supports loading
+        credentials from a socket (see `LoadCredential=` in systemd.exec(5)),
+        in which case the credential name (and requesting unit) is passed to
+        the service listening on the socket. This option therefore facilitates
+        fetching secrets from some form of secret manager service, by letting
+        the admin specify a credential name that the secret manager is
+        expecting to provide.
     */
     genJqSecretsReplacement =
       {
@@ -418,7 +430,9 @@ let
           path: lib.stringAsChars (c: if builtins.match "[a-zA-Z0-9_.#=!-]" c != null then c else "_") path;
 
         # Generate credential tag for a given index and path
-        credentialTag = index: path: "${toString index}_${sanitizePath (secrets.${path}.${attr})}";
+        credentialTag =
+          index: path:
+          secrets.${path}.credential or "${toString index}_${sanitizePath (secrets.${path}.${attr})}";
 
         credentialPath =
           index: name:
@@ -482,10 +496,7 @@ let
         */
         credentials =
           if loadCredential then
-            imap1 (
-              index: path:
-              "${toString index}_${sanitizePath (secretsRaw.${path}.${attr})}:${secretsRaw.${path}.${attr}}"
-            ) (attrNames secretsRaw)
+            imap1 (index: path: "${credentialTag index path}:${secrets.${path}.${attr}}") (attrNames secrets)
           else
             null;
       };
diff --git a/nixos/tests/utils/genJqSecretsReplacement.nix b/nixos/tests/utils/genJqSecretsReplacement.nix
index 0b99cb5d2612..91332892a37a 100644
--- a/nixos/tests/utils/genJqSecretsReplacement.nix
+++ b/nixos/tests/utils/genJqSecretsReplacement.nix
@@ -113,6 +113,46 @@ let
         ];
       };
     };
+
+    credName = {
+      set = {
+        example = [
+          {
+            irrelevant = "not interesting";
+          }
+          {
+            ignored = "ignored attr";
+            relevant = {
+              secret = {
+                _secret = secretA;
+                credential = "credNameA";
+              };
+              secretA = {
+                _secret = secretA;
+                credential = "credNameB";
+              };
+            };
+          }
+        ];
+      };
+      opts = {
+        loadCredential = true;
+      };
+      expect = {
+        example = [
+          {
+            irrelevant = "not interesting";
+          }
+          {
+            ignored = "ignored attr";
+            relevant = {
+              secret = "AAAAA";
+              secretA = "AAAAA";
+            };
+          }
+        ];
+      };
+    };
   };
 in
 {
@@ -149,6 +189,19 @@ in
   testScript = ''
     import json
     machine.start()
+
+    # These tests just look at the generated service unit files, so run them
+    # first, before boot finishes.
+    with subtest("loadCredentials-LoadCredential"):
+        credential = machine.succeed("grep LoadCredential /etc/systemd/system/genJqTest-loadCredentials.service")
+        if not credential.startswith("LoadCredential=1__nix_store_"):
+            raise Exception(f"Unexpected generated credential name:\ngot={credential}")
+    with subtest("credName-LoadCredential"):
+        credential = machine.succeed("grep LoadCredential /etc/systemd/system/genJqTest-credName.service")
+        if not credential.startswith("LoadCredential=credNameA:/nix/store/"):
+            raise Exception(f"Unexpected configured credential name A:\ngot={credential}")
+        if "LoadCredential=credNameB:/nix/store/" not in credential:
+            raise Exception(f"Unexpected configured credential name B:\ngot={credential}")
   ''
   + lib.concatStringsSep "\n" (
     lib.mapAttrsToList (
