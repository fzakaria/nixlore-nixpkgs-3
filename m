From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] openbsd.libagentx: init
Date: Sun, 11 Jan 2026 05:18:06 +0000
Message-ID: <478929.patch.5d10911cc00f@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/5d10911cc00f1662a820b411f8f8ed2e8bf90854
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/os-specific/bsd/openbsd/pkgs/libagentx.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/libagentx.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libagentx.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libagentx.nix
new file mode 100644
index 000000000000..008d7f2be718
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libagentx.nix
@@ -0,0 +1,13 @@
+{ lib, mkDerivation }:
+mkDerivation {
+  path = "lib/libagentx";
+
+  preIncludes = ''
+    mkdir -p "$out/include"
+  '';
+
+  meta = {
+    description = "OpenBSD library for implementing AgentX subagents";
+    license = lib.licenses.isc;
+  };
+}
