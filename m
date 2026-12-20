From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] openbsd.snmpd_metrics: add package
Date: Sun, 20 Dec 2026 17:07:51 +0000
Message-ID: <605124.patch.ec364eb544f2@nixpkgs.nixlore.dev>
In-Reply-To: <605124@nixpkgs.nixlore.dev>
References: <605124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605124/commits/ec364eb544f21ac2c322d03273bd5dcff98dd46c
X-GitHub-Login: iamanaws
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
