From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] oneuptime-infrastructure-agent: init at 18.7.6
Date: Tue, 08 Sep 2026 14:27:35 +0000
Message-ID: <561283.patch.3f0b1def4e34@nixpkgs.nixlore.dev>
In-Reply-To: <561283@nixpkgs.nixlore.dev>
References: <561283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561283/commits/3f0b1def4e34a7a738cd418a0b1c154e5394a408
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/on/oneuptime-infrastructure-agent/package.nix

diff --git a/pkgs/by-name/on/oneuptime-infrastructure-agent/package.nix b/pkgs/by-name/on/oneuptime-infrastructure-agent/package.nix
new file mode 100644
index 000000000000..ab7bc59f8fc7
--- /dev/null
+++ b/pkgs/by-name/on/oneuptime-infrastructure-agent/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "oneuptime-infrastructure-agent";
+  version = "18.7.6";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OneUptime";
+    repo = "oneuptime";
+    tag = finalAttrs.version;
+    hash = "sha256-gqjUg10qR8oEMPdtTlbCnl1nY56aNYto5l0kALdFWL8=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/agents/InfrastructureAgent";
+
+  vendorHash = "sha256-FyJssgfjDB1MO6endcmess7DlttuRNuSSPe9N/GC/cU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Agent that reports host metrics to a OneUptime server";
+    homepage = "https://github.com/OneUptime/oneuptime";
+    changelog = "https://github.com/OneUptime/oneuptime/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "oneuptime-infrastructure-agent";
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+})
