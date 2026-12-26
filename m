From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pcscd: don't override ExecStart=, use PCSCD_ARGS
Date: Sat, 26 Dec 2026 13:39:17 +0000
Message-ID: <607638.patch.899f256fe22a@nixpkgs.nixlore.dev>
In-Reply-To: <607638@nixpkgs.nixlore.dev>
References: <607638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607638/commits/899f256fe22a7321eaad600fd487e45bc230639a
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/pcscd.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
index d01da13f4fd7..d0d46e591807 100644
--- a/nixos/modules/services/hardware/pcscd.nix
+++ b/nixos/modules/services/hardware/pcscd.nix
@@ -115,6 +115,7 @@ in
 
     systemd.services.pcscd = {
       environment = {
+        PCSCD_ARGS = lib.escapeShellArgs cfg.extraArgs;
         PCSCLITE_HP_DROPDIR = pluginEnv;
 
         PCSCLITE_FILTER_IGNORE_READER_NAMES = lib.mkIf (cfg.ignoreReaderNames != [ ]) (
@@ -125,12 +126,6 @@ in
           cfg.extendReaderNames != null
         ) cfg.extendReaderNames;
       };
-
-      # Honor extraArgs
-      serviceConfig.ExecStart = [
-        ""
-        "${lib.getExe cfg.package} --foreground --auto-exit ${lib.escapeShellArgs cfg.extraArgs}"
-      ];
     };
 
     users.users.pcscd = {
