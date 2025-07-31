From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] fail2ban-dashboard: init at 0.6.3
Date: Thu, 31 Jul 2025 08:49:32 +0000
Message-ID: <429780.patch.e97f91750240@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/e97f917502407de4e0591b4a17c13175557975b4
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250731084932.OLqQuLxMDIMNtszHB1OusbFP2Wp90JmOXu0lxK1CUl8@z>

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../by-name/fa/fail2ban-dashboard/package.nix | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/fa/fail2ban-dashboard/package.nix

diff --git a/pkgs/by-name/fa/fail2ban-dashboard/package.nix b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
new file mode 100644
index 000000000000..6b2cc4057ed8
--- /dev/null
+++ b/pkgs/by-name/fa/fail2ban-dashboard/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "fail2ban-dashboard";
+  version = "0.6.3";
+
+  src = fetchFromGitHub {
+    owner = "webishdev";
+    repo = "fail2ban-dashboard";
+    tag = "v${version}";
+    hash = "sha256-z1zsymP9HAd9q7wCdJJ0622kcGhI9FtuxovbWo7sKf8=";
+  };
+
+  vendorHash = "sha256-puQ8BPuKzUXBDwr2qBvV2KclfxpSrtCTQSCfGaaxKqc=";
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
