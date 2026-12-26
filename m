From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graylog-6_0, graylog-6_1: mark as vulnerable
Date: Sat, 26 Dec 2026 08:33:10 +0000
Message-ID: <607551.patch.534844c1f96b@nixpkgs.nixlore.dev>
In-Reply-To: <607551@nixpkgs.nixlore.dev>
References: <607551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607551/commits/534844c1f96b198696aad4f0c2d8f28270f757f7
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 nixos/tests/graylog.nix             |  7 +++++++
 pkgs/tools/misc/graylog/6.0.nix     |  9 +++++++++
 pkgs/tools/misc/graylog/6.1.nix     | 11 +++++++++++
 pkgs/tools/misc/graylog/graylog.nix |  2 ++
 4 files changed, 29 insertions(+)

diff --git a/nixos/tests/graylog.nix b/nixos/tests/graylog.nix
index 32c419378713..bb6b3b38fcbd 100644
--- a/nixos/tests/graylog.nix
+++ b/nixos/tests/graylog.nix
@@ -3,9 +3,16 @@
   name = "graylog";
   meta.maintainers = [ ];
 
+  node.pkgsReadOnly = false;
+
   nodes.machine =
     { pkgs, ... }:
     {
+      nixpkgs.config.permittedInsecurePackages = [
+        pkgs.elasticsearch.name
+        pkgs.graylog-6_0.name
+      ];
+
       virtualisation.memorySize = 4096;
       virtualisation.diskSize = 1024 * 6;
 
diff --git a/pkgs/tools/misc/graylog/6.0.nix b/pkgs/tools/misc/graylog/6.0.nix
index e7c1499c1167..567413cdbdad 100644
--- a/pkgs/tools/misc/graylog/6.0.nix
+++ b/pkgs/tools/misc/graylog/6.0.nix
@@ -7,4 +7,13 @@ buildGraylog {
   hash = "sha256-PH3xAO4bb5SvcqZoRoQeRaIBZdGfoRd3Kcnr603hYaI=";
   maintainers = with lib.maintainers; [ bbenno ];
   license = lib.licenses.sspl;
+  knownVulnerabilities = [
+    "Graylog 6.0 is end of life"
+    "CVE-2026-142307: any user can stop or remove Data Nodes"
+    "GHSA-w9wq-g358-3x8g: privilege escalation via user management"
+    "GHSA-f333-7vgf-m2jf: privilege escalation via role assignment"
+    "CVE-2026-55841: message field injection in the Fortigate parser"
+    "GHSA-q9q2-3ppx-mwqf: stored cross-site scripting"
+    "Further advisories: https://github.com/Graylog2/graylog2-server/security/advisories"
+  ];
 }
diff --git a/pkgs/tools/misc/graylog/6.1.nix b/pkgs/tools/misc/graylog/6.1.nix
index 18384af3f714..1644ea8cc79d 100644
--- a/pkgs/tools/misc/graylog/6.1.nix
+++ b/pkgs/tools/misc/graylog/6.1.nix
@@ -7,4 +7,15 @@ buildGraylog {
   hash = "sha256-omyV4BSY9SWDFyLcQCr0+LcjRecw9C1HtvsnCJrZX1U=";
   maintainers = with lib.maintainers; [ bbenno ];
   license = lib.licenses.sspl;
+  knownVulnerabilities = [
+    "Graylog 6.1 is end of life"
+    "CVE-2026-142307: any user can stop or remove Data Nodes"
+    "GHSA-w9wq-g358-3x8g: privilege escalation via user management"
+    "GHSA-f333-7vgf-m2jf: privilege escalation via role assignment"
+    "CVE-2026-55841: message field injection in the Fortigate parser"
+    "GHSA-q9q2-3ppx-mwqf: stored cross-site scripting"
+    "CVE-2025-46827: session takeover via HTML injection"
+    "CVE-2025-30373: HTTP inputs accept messages without authentication"
+    "Further advisories: https://github.com/Graylog2/graylog2-server/security/advisories"
+  ];
 }
diff --git a/pkgs/tools/misc/graylog/graylog.nix b/pkgs/tools/misc/graylog/graylog.nix
index 7c433e7fdd96..f8875ce8a4ee 100644
--- a/pkgs/tools/misc/graylog/graylog.nix
+++ b/pkgs/tools/misc/graylog/graylog.nix
@@ -14,6 +14,7 @@
   hash,
   maintainers,
   license,
+  knownVulnerabilities ? [ ],
 }:
 stdenv.mkDerivation rec {
   pname = "graylog_${lib.versions.majorMinor version}";
@@ -53,6 +54,7 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     inherit license;
     inherit maintainers;
+    inherit knownVulnerabilities;
     mainProgram = "graylogctl";
     platforms = lib.platforms.unix;
   };
