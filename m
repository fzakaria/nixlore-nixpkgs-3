From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] openbsd.snmp: init
Date: Sun, 11 Jan 2026 05:18:10 +0000
Message-ID: <478929.patch.170ec5973b28@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/170ec5973b28aa5738da83f39242d91283bae7ed
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/os-specific/bsd/openbsd/pkgs/snmp.nix | 23 ++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/snmp.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/snmp.nix b/pkgs/os-specific/bsd/openbsd/pkgs/snmp.nix
new file mode 100644
index 000000000000..e736ee5a0a7c
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/snmp.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  mkDerivation,
+  libressl,
+  libutil,
+}:
+
+mkDerivation {
+  path = "usr.bin/snmp";
+
+  buildInputs = [
+    libressl
+    libutil
+  ];
+
+  makeFlags = [ "DPADD=" ];
+
+  meta = {
+    description = "Simple Network Management Protocol (SNMP) client";
+    license = lib.licenses.isc;
+    mainProgram = "snmp";
+  };
+}
