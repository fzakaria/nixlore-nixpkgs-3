From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] munge: make systemd create various directories for us
Date: Thu, 24 May 2018 10:05:26 +0000
Message-ID: <41017.patch.86326443402c@nixpkgs.nixlore.dev>
In-Reply-To: <41017@nixpkgs.nixlore.dev>
References: <41017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41017/commits/86326443402c7daec11d9702afd16cd9292862d4
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/munge.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/security/munge.nix b/nixos/modules/services/security/munge.nix
index 919c2c2b0e15..38c02940182c 100644
--- a/nixos/modules/services/security/munge.nix
+++ b/nixos/modules/services/security/munge.nix
@@ -35,20 +35,21 @@ in
 
     environment.systemPackages = [ pkgs.munge ];
 
-    systemd.services.munged = { 
+    systemd.services.munged = {
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
 
-      path = [ pkgs.munge pkgs.coreutils ];
+      path = with pkgs; [ munge coreutils ];
 
       preStart = ''
         chmod 0700 ${cfg.password}
-        mkdir -p /var/lib/munge -m 0711
-        mkdir -p /var/log/munge -m 0700
-        mkdir -p /run/munge -m 0755
       '';
 
       serviceConfig = {
+        RuntimeDirectory = "munge";
+        StateDirectory = "munge";
+        LogDirectory = "munge";
+        Type = "forking";
         ExecStart = "${pkgs.munge}/bin/munged --syslog --key-file ${cfg.password}";
         PIDFile = "/run/munge/munged.pid";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
