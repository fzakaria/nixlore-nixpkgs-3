From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] openbsd.libagentx: init
Date: Sat, 21 Nov 2026 12:32:57 +0000
Message-ID: <591265.patch.36694fe0f30c@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/36694fe0f30c78046fa80641ca58cb1c944468ad
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123257.hYSwtyMMy5Zr0KaKx5ADaKM-UYgpgyWrF9H_K0khpxE@z>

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
