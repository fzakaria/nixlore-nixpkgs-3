From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] openbsd.snmpd_metrics: init
Date: Sun, 11 Jan 2026 05:18:07 +0000
Message-ID: <478929.patch.55b0bebb9569@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/55b0bebb9569487a6a87071898ef767798217326
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../bsd/openbsd/pkgs/snmpd_metrics.nix        | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/snmpd_metrics.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/snmpd_metrics.nix b/pkgs/os-specific/bsd/openbsd/pkgs/snmpd_metrics.nix
new file mode 100644
index 000000000000..90281b69eccc
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/snmpd_metrics.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  mkDerivation,
+  libagentx,
+  libevent,
+  libkvm,
+}:
+
+mkDerivation {
+  path = "libexec/snmpd/snmpd_metrics";
+
+  buildInputs = [
+    libagentx
+    libevent
+    libkvm
+  ];
+
+  makeFlags = [
+    "BINDIR=$(out)/libexec/snmpd"
+    "DPADD=" # The libraries come from buildInputs.
+  ];
+
+  meta = {
+    description = "OpenBSD AgentX subagent for system and network metrics";
+    license =
+      with lib.licenses;
+      AND [
+        isc
+        bsd2 # pf.c
+      ];
+  };
+}
