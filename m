From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] openbsd.snmp_mibs: init
Date: Sun, 11 Jan 2026 05:18:08 +0000
Message-ID: <478929.patch.dcd84dfd5214@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/dcd84dfd521435fffbfa22371b1c35902678bd88
X-GitHub-Login: DeimElias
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
