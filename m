From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] openbsd.libagentx: add package
Date: Sun, 20 Dec 2026 17:07:50 +0000
Message-ID: <605124.patch.e314bf2bbb40@nixpkgs.nixlore.dev>
In-Reply-To: <605124@nixpkgs.nixlore.dev>
References: <605124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605124/commits/e314bf2bbb4039b12519d0c2ea79a4be1007f214
X-GitHub-Login: iamanaws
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
