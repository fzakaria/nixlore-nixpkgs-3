From: "Nathan Bijnens" <nathan@nathan.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Copy.com: delay startup to after local-fs.target
Date: Fri, 15 Aug 2014 18:39:34 +0000
Message-ID: <3617.patch.13490459e20e@nixpkgs.nixlore.dev>
In-Reply-To: <3617@nixpkgs.nixlore.dev>
References: <3617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3617/commits/13490459e20ea04725fdc4fc02f76c4d8cb4da65
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/copy-com.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/copy-com.nix b/nixos/modules/services/networking/copy-com.nix
index 0d3f6296092f..36bd29109b8a 100755
--- a/nixos/modules/services/networking/copy-com.nix
+++ b/nixos/modules/services/networking/copy-com.nix
@@ -39,7 +39,7 @@ in
 
     systemd.services."copy-com-${cfg.user}" = {
       description = "Copy.com Client";
-      after = [ "network.target" ];
+      after = [ "network.target" "local-fs.target" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         ExecStart = "${pkgs.copy-com}/bin/copy_console ${if cfg.debug then "-consoleOutput -debugToConsole=dirwatch,path-watch,csm_path,csm -debug -console" else ""}";
