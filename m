From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] added option to specify which packages are available to the system incrontab recommendation by @jtojnar and @maurer
Date: Sun, 26 Aug 2018 01:14:43 +0000
Message-ID: <45638.patch.d9943e6bba6c@nixpkgs.nixlore.dev>
In-Reply-To: <45638@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638/commits/d9943e6bba6c325c8d7bf11f4c91ad00f861e566
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/incron.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
index c850bad881c4..b366597fb2b2 100644
--- a/nixos/modules/services/monitoring/incron.nix
+++ b/nixos/modules/services/monitoring/incron.nix
@@ -53,6 +53,13 @@ in
         '';
       };
 
+      extraPackages = mkOption {
+        type = types.listOf types.package;
+        default = [];
+        example = "[ pkgs.rsync ];";
+        description = "Extra packages available to the system incrontab.";
+      };
+
     };
 
   };
@@ -84,7 +91,7 @@ in
     systemd.services.incron = {
       description = "File system events scheduler";
       wantedBy = [ "multi-user.target" ];
-      path = [ config.system.path ];
+      path = cfg.extraPackages;
       preStart = "mkdir -m 710 -p /var/spool/incron";
       serviceConfig.Type = "forking";
       serviceConfig.PIDFile = "/run/incrond.pid";
