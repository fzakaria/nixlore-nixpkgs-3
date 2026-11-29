From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adguardexporter: init at 1.3.0
Date: Sun, 29 Nov 2026 21:59:18 +0000
Message-ID: <595249.patch.36c67de763f0@nixpkgs.nixlore.dev>
In-Reply-To: <595249@nixpkgs.nixlore.dev>
References: <595249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595249/commits/36c67de763f07a9b984ac9b1717b66bf3ee68226
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Claude Code (Claude Sonnet 5.6)
---
 pkgs/by-name/ad/adguardexporter/package.nix | 36 +++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ad/adguardexporter/package.nix

diff --git a/pkgs/by-name/ad/adguardexporter/package.nix b/pkgs/by-name/ad/adguardexporter/package.nix
new file mode 100644
index 000000000000..bbca476469f2
--- /dev/null
+++ b/pkgs/by-name/ad/adguardexporter/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "adguardexporter";
+  version = "1.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "znandev";
+    repo = "adguardexporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0sta8lbN4BSPZbO2vxh2prx5JZZsckOThbojMLLJfkw=";
+  };
+
+  vendorHash = "sha256-daVQBj4MfFKwxEuX/PVdqDRKNXSQ0+/QQ5/1D/P6Rdo=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Prometheus exporter for AdGuard Home";
+    homepage = "https://github.com/znandev/adguardexporter";
+    changelog = "https://github.com/znandev/adguardexporter/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tioan ];
+    mainProgram = "adguardexporter";
+    platforms = lib.platforms.unix;
+  };
+})
