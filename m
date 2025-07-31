From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fail2ban-dashboard: init at 0.14.1
Date: Thu, 31 Jul 2025 08:49:32 +0000
Message-ID: <429780.patch.f1cd71759ace@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/f1cd71759ace649a1046fc67c8fdee2468522faf
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../by-name/fa/fail2ban-dashboard/package.nix | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/fa/fail2ban-dashboard/package.nix

diff --git a/pkgs/by-name/fa/fail2ban-dashboard/package.nix b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
new file mode 100644
index 000000000000..d3fdeee26e67
--- /dev/null
+++ b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+}:
+
+buildGo127Module rec {
+  pname = "fail2ban-dashboard";
+  version = "0.14.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "webishdev";
+    repo = "fail2ban-dashboard";
+    tag = "v${version}";
+    hash = "sha256-DOwSagXzNAfB1ePztvtmR26jBVOvmHgXdqAwHj50wCo=";
+  };
+
+  vendorHash = "sha256-aCQ8KhoQ27pjjce5CpYNX4817EXDyDLCB+/1M0plQnc=";
+
+  meta = {
+    description = "Web based dashboard for fail2ban";
+    homepage = "https://github.com/webishdev/fail2ban-dashboard";
+    changelog = "https://github.com/webishdev/fail2ban-dashboard/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
+    platforms = lib.platforms.linux;
+    mainProgram = "fail2ban-dashboard";
+  };
+}
