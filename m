From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] added a check to make sure a situation where a defined configuration wouldn't be unused as per recommended by @maurer
Date: Sun, 26 Aug 2018 01:14:42 +0000
Message-ID: <45638.patch.3d1091eb5b50@nixpkgs.nixlore.dev>
In-Reply-To: <45638@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638/commits/3d1091eb5b50667b71cd174b0beaadddceba2364
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/incron.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
index edba38140c6c..c850bad881c4 100644
--- a/nixos/modules/services/monitoring/incron.nix
+++ b/nixos/modules/services/monitoring/incron.nix
@@ -59,6 +59,12 @@ in
 
   config = mkIf cfg.enable {
 
+    assertions = [
+      { assertion = cfg.allow != null -> cfg.deny == null;
+        message = "If `services.incron.allow` is set then `services.incron.deny` will be ignored.";
+      }
+    ];
+
     environment.systemPackages = [ pkgs.incron ];
 
     security.wrappers.incrontab.source = "${pkgs.incron}/bin/incrontab";
