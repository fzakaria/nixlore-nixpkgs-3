From: "baroncharlus" <baroncharlus@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] networking/stubby.nix: adding debug level logging bool
Date: Tue, 10 Apr 2018 01:59:28 +0000
Message-ID: <38667.patch.dbe6db464498@nixpkgs.nixlore.dev>
In-Reply-To: <38667@nixpkgs.nixlore.dev>
References: <38667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38667/commits/dbe6db464498930defe5644d45b4c8cf0876c649
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the option to turn on debug logging.
---
 nixos/modules/services/networking/stubby.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
index e0c84d339231..9caa2456234b 100644
--- a/nixos/modules/services/networking/stubby.nix
+++ b/nixos/modules/services/networking/stubby.nix
@@ -161,6 +161,12 @@ in
         '';
       };
 
+      debugLogging = mkOption {
+        default = false;
+        type = types.bool;
+        description = "enable debug level logging.";
+      };
+
       extraConfig = mkOption {
         default = "";
         type = types.lines;
@@ -183,7 +189,7 @@ in
       serviceConfig = {
         AmbientCapabilities = "CAP_NET_BIND_SERVICE";
         CapabilitiesBoundingSet = "CAP_NET_BIND_SERVICE";
-        ExecStart = "${pkgs.stubby}/bin/stubby -C ${confFile}";
+        ExecStart = "${pkgs.stubby}/bin/stubby -C ${confFile} ${optionalString cfg.debugLogging "-l"}";
         DynamicUser = true;
       };
     };
