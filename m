From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] openbsd.snmp: init
Date: Sun, 20 Dec 2026 17:07:54 +0000
Message-ID: <605124.patch.4438294fa330@nixpkgs.nixlore.dev>
In-Reply-To: <605124@nixpkgs.nixlore.dev>
References: <605124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605124/commits/4438294fa330c2643e29c639b56ba5f23006a0ef
X-GitHub-Login: iamanaws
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
