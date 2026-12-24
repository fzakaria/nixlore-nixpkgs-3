From: "nima" <113363856+nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magpie: init at 0.1.7428
Date: Thu, 24 Dec 2026 12:53:24 +0000
Message-ID: <606900.patch.d2334d2d917e@nixpkgs.nixlore.dev>
In-Reply-To: <606900@nixpkgs.nixlore.dev>
References: <606900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606900/commits/d2334d2d917e9ae862c181c677abdfd1a9e92968
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removed budgie-desktop magpie relied on a stale throw alias; the name is
free again for yetone/magpie, so drop the obsolete alias.

Assisted-by: pi (deepseek-v4.1-flash)
---
 pkgs/by-name/ma/magpie/package.nix | 50 ++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix         |  1 -
 2 files changed, 50 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ma/magpie/package.nix

diff --git a/pkgs/by-name/ma/magpie/package.nix b/pkgs/by-name/ma/magpie/package.nix
new file mode 100644
index 000000000000..36d3272755df
--- /dev/null
+++ b/pkgs/by-name/ma/magpie/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "magpie";
+  version = "0.1.7428";
+
+  src = fetchFromGitHub {
+    owner = "yetone";
+    repo = "magpie";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WVO/HSvoa/jFCFW+0YKnmDGJ0XC5acRlE0NvTUubZO8=";
+  };
+
+  vendorHash = "sha256-6kV+AUDffxwFeFB21k4q/THCysuGWQWnT0BYrMh7R0M=";
+  __structuredAttrs = true;
+
+  subPackages = [ "." ];
+  tags = [
+    "nogui"
+    "grpcnotrace"
+  ];
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "main.version=${finalAttrs.version}"
+  ];
+
+  # The upstream suite needs network access and is not needed to build the
+  # terminal-only binary.
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "One local gateway and model picker for every AI agent";
+    homepage = "https://github.com/yetone/magpie";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+    platforms = lib.platforms.unix;
+    mainProgram = "magpie";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4cddd0a60cda..c0901b3c0e46 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1860,7 +1860,6 @@ mapAliases {
   MACS2 = throw "'MACS2' has been renamed to/replaced by 'macs2'"; # Converted to throw 2025-10-27
   magma_2_6_2 = throw "'magma_2_6_2' has been removed, use the latest 'magma' package instead."; # Added 2025-07-20
   magma_2_7_2 = throw "'magma_2_7_2' has been removed, use the latest 'magma' package instead."; # Added 2025-07-20
-  magpie = throw "'magpie' has been removed, no longer used by budgie-desktop."; # Added 2025-11-19
   maia-icon-theme = throw "'maia-icon-theme' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   mailcore2 = throw "'mailcore2' has been removed due to lack of upstream maintenance."; # Added 2025-06-09
   mailnag = throw "mailnag has been removed because it has been marked as broken since 2022."; # Added 2025-10-12
