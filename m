From: "arch-fan" <juanserracines@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sunshine: grant CAP_SYS_NICE with capSysAdmin
Date: Mon, 28 Dec 2026 07:40:25 +0000
Message-ID: <608376.patch.dc198ea4fb1c@nixpkgs.nixlore.dev>
In-Reply-To: <608376@nixpkgs.nixlore.dev>
References: <608376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608376/commits/dc198ea4fb1ce3a6bcc4c005fb8d6c7261f4f4d3
X-GitHub-Login: arch-fan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/networking/sunshine.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/sunshine.nix b/nixos/modules/services/networking/sunshine.nix
index 3dbb30863cc0..96bdab4ed2c3 100644
--- a/nixos/modules/services/networking/sunshine.nix
+++ b/nixos/modules/services/networking/sunshine.nix
@@ -45,7 +45,8 @@ in
       type = bool;
       default = false;
       description = ''
-        Whether to give the Sunshine binary CAP_SYS_ADMIN, required for DRM/KMS screen capture.
+        Whether to give the Sunshine binary CAP_SYS_ADMIN, required for DRM/KMS screen capture,
+        and CAP_SYS_NICE, required for high-priority EGL contexts.
       '';
     };
     autoStart = mkOption {
@@ -163,7 +164,7 @@ in
     security.wrappers.sunshine = mkIf cfg.capSysAdmin {
       owner = "root";
       group = "root";
-      capabilities = "cap_sys_admin+p";
+      capabilities = "cap_sys_admin,cap_sys_nice+p";
       source = getExe cfg.package;
     };
 
