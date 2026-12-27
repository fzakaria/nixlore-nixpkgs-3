From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pcscd: don't override ExecStart=, use PCSCD_ARGS
Date: Sun, 27 Dec 2026 16:19:19 +0000
Message-ID: <608120.patch.c7e3e85cdee6@nixpkgs.nixlore.dev>
In-Reply-To: <608120@nixpkgs.nixlore.dev>
References: <608120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608120/commits/c7e3e85cdee6691d3c0a58ae601b3ee22e469206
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
