From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] openbsd.snmpd: add package
Date: Sun, 20 Dec 2026 17:07:53 +0000
Message-ID: <605124.patch.6aaf6f1b7c32@nixpkgs.nixlore.dev>
In-Reply-To: <605124@nixpkgs.nixlore.dev>
References: <605124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605124/commits/6aaf6f1b7c32e7525460481c923b15bca4e2afc7
X-GitHub-Login: iamanaws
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
