From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] openbsd.snmp_mibs: add package
Date: Sun, 20 Dec 2026 17:07:52 +0000
Message-ID: <605124.patch.9e3137bf1526@nixpkgs.nixlore.dev>
In-Reply-To: <605124@nixpkgs.nixlore.dev>
References: <605124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605124/commits/9e3137bf1526886a7ce3a36d7a9de3be18016509
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../bsd/openbsd/pkgs/snmp_mibs.nix            | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/snmp_mibs.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/snmp_mibs.nix b/pkgs/os-specific/bsd/openbsd/pkgs/snmp_mibs.nix
new file mode 100644
index 000000000000..124eb1aa9221
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/snmp_mibs.nix
@@ -0,0 +1,24 @@
+{ lib, mkDerivation }:
+
+mkDerivation {
+  pname = "snmp-mibs";
+  path = "share/snmp";
+  noCC = true;
+
+  makeFlags = [ "BINDIR=$(out)/share" ];
+
+  preInstall = ''
+    mkdir -p "$out/share/snmp/mibs"
+  '';
+
+  meta = {
+    description = "Management Information Base (MIB) files for OpenBSD's SNMP daemon";
+    license =
+      with lib.licenses;
+      AND [
+        isc # OpenBSD
+        bsd2 # IETF and IANA
+        free # Older IETF MIBs
+      ];
+  };
+}
