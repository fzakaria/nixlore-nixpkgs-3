From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gateone: include SSL_CERT_FILE environment
Date: Tue, 26 Jan 2016 17:09:16 +0000
Message-ID: <12628.patch.6106ca577c35@nixpkgs.nixlore.dev>
In-Reply-To: <12628@nixpkgs.nixlore.dev>
References: <12628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12628/commits/6106ca577c3543893ff83e0c60c49af98b2b5a9c
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/gateone.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/gateone.nix b/nixos/modules/services/networking/gateone.nix
index 78ff0b76198c..b2c3c4a94131 100644
--- a/nixos/modules/services/networking/gateone.nix
+++ b/nixos/modules/services/networking/gateone.nix
@@ -21,7 +21,7 @@ options = {
 };
 config = mkIf cfg.enable {
   environment.systemPackages = with pkgs.pythonPackages; [
-    gateone pkgs.openssh pkgs.procps pkgs.coreutils pkgs.cacert];
+    gateone pkgs.openssh pkgs.procps pkgs.coreutils pkgs.cacert pkgs.openssl];
 
   users.extraUsers.gateone = {
     description = "GateOne privilege separation user";
@@ -32,7 +32,7 @@ config = mkIf cfg.enable {
 
   systemd.services.gateone = with pkgs; {
     description = "GateOne web-based terminal";
-    path = [ pythonPackages.gateone nix openssh procps coreutils ];
+    path = [ pythonPackages.gateone nix openssh procps coreutils cacert openssl ];
     preStart = ''
       if [ ! -d ${cfg.settingsDir} ] ; then
         mkdir -m 0750 -p ${cfg.settingsDir}
@@ -43,7 +43,7 @@ config = mkIf cfg.enable {
         chown -R gateone.gateone ${cfg.pidDir}
       fi
       '';
-    #unitConfig.RequiresMountsFor = "${cfg.settingsDir}";
+    environment = { SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt"; };
     serviceConfig = {
       ExecStart = ''${pythonPackages.gateone}/bin/gateone --settings_dir=${cfg.settingsDir} --pid_file=${cfg.pidDir}/gateone.pid --gid=${toString config.ids.gids.gateone} --uid=${toString config.ids.uids.gateone}'';
       User = "gateone";
