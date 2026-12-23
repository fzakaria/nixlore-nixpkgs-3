From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/tests/step-ca: migrate to static snakeoil certificates
Date: Wed, 23 Dec 2026 11:39:45 +0000
Message-ID: <606373.patch.b2cf3767ee3e@nixpkgs.nixlore.dev>
In-Reply-To: <606373@nixpkgs.nixlore.dev>
References: <606373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606373/commits/b2cf3767ee3ed982c54c3c37e5bb0248f8eb626d
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapted from the common ACME snakeoil certs.
---
 nixos/tests/step-ca/acme.nix                  | 24 ++++++---------
 nixos/tests/step-ca/snakeoil-certs/README.md  | 18 ++++++++++++
 .../step-ca/snakeoil-certs/generate-certs.nix | 29 +++++++++++++++++++
 .../snakeoil-certs/intermediate-password.txt  |  1 +
 .../snakeoil-certs/intermediate_ca.crt        | 11 +++++++
 .../snakeoil-certs/intermediate_ca.key        |  8 +++++
 .../step-ca/snakeoil-certs/root-password.txt  |  1 +
 .../tests/step-ca/snakeoil-certs/root_ca.crt  | 10 +++++++
 .../tests/step-ca/snakeoil-certs/root_ca.key  |  8 +++++
 .../step-ca/snakeoil-certs/snakeoil-certs.nix | 12 ++++++++
 10 files changed, 107 insertions(+), 15 deletions(-)
 create mode 100644 nixos/tests/step-ca/snakeoil-certs/README.md
 create mode 100644 nixos/tests/step-ca/snakeoil-certs/generate-certs.nix
 create mode 100644 nixos/tests/step-ca/snakeoil-certs/intermediate-password.txt
 create mode 100644 nixos/tests/step-ca/snakeoil-certs/intermediate_ca.crt
 create mode 100644 nixos/tests/step-ca/snakeoil-certs/intermediate_ca.key
 create mode 100644 nixos/tests/step-ca/snakeoil-certs/root-password.txt
 create mode 100644 nixos/tests/step-ca/snakeoil-certs/root_ca.crt
 create mode 100644 nixos/tests/step-ca/snakeoil-certs/root_ca.key
 create mode 100644 nixos/tests/step-ca/snakeoil-certs/snakeoil-certs.nix

diff --git a/nixos/tests/step-ca/acme.nix b/nixos/tests/step-ca/acme.nix
index 381340fa1ae1..f24f62aeb400 100644
--- a/nixos/tests/step-ca/acme.nix
+++ b/nixos/tests/step-ca/acme.nix
@@ -1,12 +1,6 @@
 { pkgs, ... }:
 let
-  test-certificates = pkgs.runCommandLocal "test-certificates" { } ''
-    mkdir -p $out
-    echo insecure-root-password > $out/root-password-file
-    echo insecure-intermediate-password > $out/intermediate-password-file
-    ${pkgs.step-cli}/bin/step certificate create "Example Root CA" $out/root_ca.crt $out/root_ca.key --password-file=$out/root-password-file --profile root-ca
-    ${pkgs.step-cli}/bin/step certificate create "Example Intermediate CA 1" $out/intermediate_ca.crt $out/intermediate_ca.key --password-file=$out/intermediate-password-file --ca-password-file=$out/root-password-file --profile intermediate-ca --ca $out/root_ca.crt --ca-key $out/root_ca.key
-  '';
+  snakeoilCerts = import ./snakeoil-certs/snakeoil-certs.nix;
 in
 {
   name = "step-ca";
@@ -14,7 +8,7 @@ in
     caserver =
       { config, pkgs, ... }:
       {
-        environment.etc.password-file.source = "${test-certificates}/intermediate-password-file";
+        environment.etc.password-file.source = snakeoilCerts.intermediate.password;
         services.step-ca = {
           enable = true;
           address = "[::]";
@@ -23,9 +17,9 @@ in
           intermediatePasswordFile = "/etc/${config.environment.etc.password-file.target}";
           settings = {
             dnsNames = [ "caserver" ];
-            root = "${test-certificates}/root_ca.crt";
-            crt = "${test-certificates}/intermediate_ca.crt";
-            key = "${test-certificates}/intermediate_ca.key";
+            root = snakeoilCerts.root.cert;
+            crt = snakeoilCerts.intermediate.cert;
+            key = snakeoilCerts.intermediate.key;
             db = {
               type = "badger";
               dataSource = "/var/lib/step-ca/db";
@@ -49,7 +43,7 @@ in
         security.acme.defaults.email = "root@example.org";
         security.acme.acceptTerms = true;
 
-        security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
+        security.pki.certificateFiles = [ snakeoilCerts.root.cert ];
 
         networking.firewall.allowedTCPPorts = [
           80
@@ -70,7 +64,7 @@ in
     caclientcaddy =
       { config, pkgs, ... }:
       {
-        security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
+        security.pki.certificateFiles = [ snakeoilCerts.root.cert ];
 
         networking.firewall.allowedTCPPorts = [
           80
@@ -99,7 +93,7 @@ in
             email = "root@example.org";
           };
         };
-        security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
+        security.pki.certificateFiles = [ snakeoilCerts.root.cert ];
 
         networking.firewall.allowedTCPPorts = [
           80
@@ -126,7 +120,7 @@ in
     catester =
       { config, pkgs, ... }:
       {
-        security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
+        security.pki.certificateFiles = [ snakeoilCerts.root.cert ];
       };
   };
 
diff --git a/nixos/tests/step-ca/snakeoil-certs/README.md b/nixos/tests/step-ca/snakeoil-certs/README.md
new file mode 100644
index 000000000000..2dbbe42421a5
--- /dev/null
+++ b/nixos/tests/step-ca/snakeoil-certs/README.md
@@ -0,0 +1,18 @@
+# Fake Certificate Authority for step-ca testing
+
+## "Snake oil" certs
+
+The snake oil certs are hard-coded into the repo for reasons explained [here](https://github.com/NixOS/nixpkgs/pull/91121#discussion_r505410235).
+The root of the issue is that Nix will hash the derivation based on the arguments
+to mkDerivation, not the output. `step-cli` will
+always generate a random certificate even if the arguments are unchanged. As a
+result, it's possible to end up in a situation where the cached and local
+generated certs mismatch and cause issues with testing.
+
+To generate new certificates, run the following commands:
+
+```bash
+nix-build generate-certs.nix
+cp result/* .
+rm result
+```
diff --git a/nixos/tests/step-ca/snakeoil-certs/generate-certs.nix b/nixos/tests/step-ca/snakeoil-certs/generate-certs.nix
new file mode 100644
index 000000000000..1c788cefd60e
--- /dev/null
+++ b/nixos/tests/step-ca/snakeoil-certs/generate-certs.nix
@@ -0,0 +1,29 @@
+{
+  pkgs ? import <nixpkgs> { },
+  step-cli ? pkgs.step-cli,
+  runCommand ? pkgs.runCommand,
+}:
+runCommand "step-snakeoil-ca"
+  {
+    nativeBuildInputs = [ step-cli ];
+  }
+  ''
+    mkdir $out
+    step crypto rand > $out/root-password.txt
+    step crypto rand > $out/intermediate-password.txt
+
+    step certificate create "Snakeoil Root CA" \
+      --password-file=$out/root-password.txt \
+      --profile root-ca \
+      --not-after 2050-01-01T00:00:00Z \
+      $out/root_ca.crt $out/root_ca.key
+
+    step certificate create "Snakeoil Intermediate CA 1" \
+      --password-file=$out/intermediate-password.txt \
+      --ca-password-file=$out/root-password.txt \
+      --profile intermediate-ca \
+      --ca $out/root_ca.crt \
+      --ca-key $out/root_ca.key \
+      --not-after 2050-01-01T00:00:00Z \
+      $out/intermediate_ca.crt $out/intermediate_ca.key
+  ''
diff --git a/nixos/tests/step-ca/snakeoil-certs/intermediate-password.txt b/nixos/tests/step-ca/snakeoil-certs/intermediate-password.txt
new file mode 100644
index 000000000000..7cb66f601a7a
--- /dev/null
+++ b/nixos/tests/step-ca/snakeoil-certs/intermediate-password.txt
@@ -0,0 +1 @@
+?LC/]oi8uM'y$c3i>LBF34I^T)u5x%Rh
diff --git a/nixos/tests/step-ca/snakeoil-certs/intermediate_ca.crt b/nixos/tests/step-ca/snakeoil-certs/intermediate_ca.crt
new file mode 100644
index 000000000000..8aaa75ade3f1
--- /dev/null
+++ b/nixos/tests/step-ca/snakeoil-certs/intermediate_ca.crt
@@ -0,0 +1,11 @@
+-----BEGIN CERTIFICATE-----
+MIIBpzCCAUygAwIBAgIQB/MIO3/HklK+Qiv5S+8gmDAKBggqhkjOPQQDAjAbMRkw
+FwYDVQQDExBTbmFrZW9pbCBSb290IENBMCAXDTI2MTIyMzEwMDMzMloYDzIwNTAw
+MTAxMDAwMDAwWjAlMSMwIQYDVQQDExpTbmFrZW9pbCBJbnRlcm1lZGlhdGUgQ0Eg
+MTBZMBMGByqGSM49AgEGCCqGSM49AwEHA0IABJp0US8E9KO8BW/vegrjRHoy8Nez
+D6Fc0BNDTwhzhtBQ1M3Omdg1kPbMitHpuZsyPTBS8Jbg5FOjPQPF7DwR4fGjZjBk
+MA4GA1UdDwEB/wQEAwIBBjASBgNVHRMBAf8ECDAGAQH/AgEAMB0GA1UdDgQWBBSz
+tJtocb1vZsCcPaZjkWbUSu7AzTAfBgNVHSMEGDAWgBTqvGDxL1GxN29oXPkeTpnp
+6mghMTAKBggqhkjOPQQDAgNJADBGAiEA/D2R9vr2ip0qXpXbCL5OeoIsx3YfgYEh
+2xYFoVhVZaQCIQDKXNBhPTjE1N+50c/Rt9xLJJ592v3/1QS6ZKqoHRQKYQ==
+-----END CERTIFICATE-----
diff --git a/nixos/tests/step-ca/snakeoil-certs/intermediate_ca.key b/nixos/tests/step-ca/snakeoil-certs/intermediate_ca.key
new file mode 100644
index 000000000000..8f7c29f911cb
--- /dev/null
+++ b/nixos/tests/step-ca/snakeoil-certs/intermediate_ca.key
@@ -0,0 +1,8 @@
+-----BEGIN EC PRIVATE KEY-----
+Proc-Type: 4,ENCRYPTED
+DEK-Info: AES-256-CBC,9925fee031ed069d0ab5d62b8cb3d687
+
+qSpjWT8Q61VqoyWhnh2C7E86NyvomH8qPGsod6+IxHiyH28XpLnujdpcJGx/wwjg
+pyHePM584FpD6Vi4yhv5O/WYobz1savIzEnZ+mARCun1E+b8kek4e75pvnfcuqTl
+dVOT03YuE0zc3mUyeZxITUlrFyW25XVyTKBILu4aTQk=
+-----END EC PRIVATE KEY-----
diff --git a/nixos/tests/step-ca/snakeoil-certs/root-password.txt b/nixos/tests/step-ca/snakeoil-certs/root-password.txt
new file mode 100644
index 000000000000..abdffd39008b
--- /dev/null
+++ b/nixos/tests/step-ca/snakeoil-certs/root-password.txt
@@ -0,0 +1 @@
+Ljc{vi@{y\[7w./e>Xvh2cd1*Ub!tLO6
diff --git a/nixos/tests/step-ca/snakeoil-certs/root_ca.crt b/nixos/tests/step-ca/snakeoil-certs/root_ca.crt
new file mode 100644
index 000000000000..7ac3151c7e9b
--- /dev/null
+++ b/nixos/tests/step-ca/snakeoil-certs/root_ca.crt
@@ -0,0 +1,10 @@
+-----BEGIN CERTIFICATE-----
+MIIBezCCASGgAwIBAgIQBBi//B5/rgAKBQl1+G7H1DAKBggqhkjOPQQDAjAbMRkw
+FwYDVQQDExBTbmFrZW9pbCBSb290IENBMCAXDTI2MTIyMzEwMDMzMloYDzIwNTAw
+MTAxMDAwMDAwWjAbMRkwFwYDVQQDExBTbmFrZW9pbCBSb290IENBMFkwEwYHKoZI
+zj0CAQYIKoZIzj0DAQcDQgAEEANg/zzheNYpkof6iN9+J8hnU9BumhNmRJdGN9qy
+OWgwy9OLryMhbjd6dN7YeFyNdfjBm0ia6Qn1Oqeahx8v6aNFMEMwDgYDVR0PAQH/
+BAQDAgEGMBIGA1UdEwEB/wQIMAYBAf8CAQEwHQYDVR0OBBYEFOq8YPEvUbE3b2hc
++R5OmenqaCExMAoGCCqGSM49BAMCA0gAMEUCICUioIm+A6j7aaTkAci6DIjVLOMR
+pfLMrNR8+qStjFexAiEA6WOddkwbaUtXe5XKx8zJvciCutCl50FfjFaDWO75v7E=
+-----END CERTIFICATE-----
diff --git a/nixos/tests/step-ca/snakeoil-certs/root_ca.key b/nixos/tests/step-ca/snakeoil-certs/root_ca.key
new file mode 100644
index 000000000000..5d754493a2e3
--- /dev/null
+++ b/nixos/tests/step-ca/snakeoil-certs/root_ca.key
@@ -0,0 +1,8 @@
+-----BEGIN EC PRIVATE KEY-----
+Proc-Type: 4,ENCRYPTED
+DEK-Info: AES-256-CBC,ceada827ffb0f324ed0df30fa9741b37
+
+KZoGCW4AjmXYImmo+/WSLuJT9fV3I6lSsezifx9rvYnvEUijjneykgB9APsd7axY
+3+dAzvt+En0vaA5BdtGUPiziv0tWADjCUNl1a6TXrbP4iDNsHOpVgYOt1Ayq8qA4
+zx9AU1UCXmVoaPd5sssBOPTBZlZXu0F3SpkEupKmEeE=
+-----END EC PRIVATE KEY-----
diff --git a/nixos/tests/step-ca/snakeoil-certs/snakeoil-certs.nix b/nixos/tests/step-ca/snakeoil-certs/snakeoil-certs.nix
new file mode 100644
index 000000000000..ff82ed72a41f
--- /dev/null
+++ b/nixos/tests/step-ca/snakeoil-certs/snakeoil-certs.nix
@@ -0,0 +1,12 @@
+{
+  root = {
+    cert = ./root_ca.crt;
+    key = ./root_ca.key;
+    password = ./root-password.txt;
+  };
+  intermediate = {
+    cert = ./intermediate_ca.crt;
+    key = ./intermediate_ca.key;
+    password = ./intermediate-password.txt;
+  };
+}
