From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] openbsd.snmpd_metrics: init
Date: Sat, 21 Nov 2026 12:32:58 +0000
Message-ID: <591265.patch.ab68d5fadc74@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/ab68d5fadc741624d722033aff6cb250551ddb8d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123258.5z2tSmA1-k_UhZ1EMDMxxNEmBuH1CP0fO5zJ00zrfUc@z>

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
