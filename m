From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autossh.nix: remove the 'enable' option
Date: Wed, 28 Oct 2015 19:27:42 +0000
Message-ID: <10676.patch.dd53a3b31783@nixpkgs.nixlore.dev>
In-Reply-To: <10676@nixpkgs.nixlore.dev>
References: <10676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10676/commits/dd53a3b31783db5a14d82fffafbf8b4b052e410f
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/autossh.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/autossh.nix b/nixos/modules/services/networking/autossh.nix
index 0294abc12487..1e7cc869e2c5 100644
--- a/nixos/modules/services/networking/autossh.nix
+++ b/nixos/modules/services/networking/autossh.nix
@@ -16,14 +16,6 @@ in
 
     services.autossh = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable the AutoSSH, the SSH sessions manager
-        '';
-      };
-
       sessions = mkOption {
         type = types.listOf (types.submodule {
           options = {
@@ -54,8 +46,8 @@ in
                 Arguments to be passed to AutoSSH and retransmitted to SSH
                 process. Some meaningful options include -N (don't run remote
                 command), -D (open SOCKS proxy on local port), -R (forward
-                remote port), -L (forward local port), -v (Enable debug). Check
-                ssh manual for the complete list.
+                remote port), -L (forward local port), -v (Verbose mode).
+                Check ssh manual for the complete list.
               '';
             };
           };
@@ -83,7 +75,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = mkIf ((length cfg.sessions) > 0) {
 
     systemd.services =
 
