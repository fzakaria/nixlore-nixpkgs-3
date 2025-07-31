From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] fail2ban-dashboard: init at 0.14.1
Date: Thu, 31 Jul 2025 08:49:32 +0000
Message-ID: <429780.patch.29702c4d8232@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/29702c4d82321e7798b08985c43a563d458fdddc
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250731084932.TcIntMitjLHf_dNQwmXlDZdbW1GFaGOLGFfL8R90pRA@z>

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../by-name/fa/fail2ban-dashboard/package.nix | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/fa/fail2ban-dashboard/package.nix

diff --git a/pkgs/by-name/fa/fail2ban-dashboard/package.nix b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
new file mode 100644
index 000000000000..711b673d159c
--- /dev/null
+++ b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+}:
+
+buildGo127Module rec {
+  pname = "fail2ban-dashboard";
+  version = "0.14.1";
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
