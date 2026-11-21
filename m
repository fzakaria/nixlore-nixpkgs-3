From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] openbsd.snmp_mibs: init
Date: Sat, 21 Nov 2026 12:32:59 +0000
Message-ID: <591265.patch.1b732330cc47@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/1b732330cc4733a0c33a30222e29444a2cc4deb8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123259.rncQXIVtyHrsXS9AyalWXJMvcVqqmV0l8tujMVmZjlw@z>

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
