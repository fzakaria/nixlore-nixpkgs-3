From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] openbsd.snmpd: init
Date: Sun, 11 Jan 2026 05:18:09 +0000
Message-ID: <478929.patch.70d34bb18058@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/70d34bb18058d90a539bfdb68df9d39f4e30d080
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/os-specific/bsd/openbsd/pkgs/snmpd.nix | 40 +++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/snmpd.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/snmpd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/snmpd.nix
new file mode 100644
index 000000000000..9a79b460b8c9
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/snmpd.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  mkDerivation,
+  byacc,
+  libevent,
+  libressl,
+  libutil,
+  snmp_mibs,
+  snmpd_metrics,
+}:
+
+mkDerivation {
+  path = "usr.sbin/snmpd";
+
+  extraNativeBuildInputs = [ byacc ];
+
+  buildInputs = [
+    libevent
+    libressl
+    libutil
+  ];
+
+  makeFlags = [ "DPADD=" ];
+
+  # OpenBSD's yacc includes these headers in generated parsers.
+  env.NIX_CFLAGS_COMPILE = "-include stdlib.h -include string.h";
+
+  postPatch = ''
+    substituteInPlace usr.sbin/snmpd/snmpd.h \
+      --replace-fail /usr/libexec/snmpd ${snmpd_metrics}/libexec/snmpd
+    substituteInPlace usr.sbin/snmpd/parse.y \
+      --replace-fail /usr/share/snmp/mibs ${snmp_mibs}/share/snmp/mibs
+  '';
+
+  meta = {
+    description = "Simple Network Management Protocol (SNMP) daemon";
+    license = lib.licenses.isc;
+    mainProgram = "snmpd";
+  };
+}
