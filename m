From: "uwap" <me@uwap.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add a package option for quassel
Date: Fri, 04 Nov 2016 15:25:44 +0000
Message-ID: <20159.patch.62ee4a212cb0@nixpkgs.nixlore.dev>
In-Reply-To: <20159@nixpkgs.nixlore.dev>
References: <20159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20159/commits/62ee4a212cb0f387f5f17159a536540ea15c343e
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/quassel.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
index 99269c49e8f1..3f0906fdb80d 100644
--- a/nixos/modules/services/networking/quassel.nix
+++ b/nixos/modules/services/networking/quassel.nix
@@ -3,8 +3,8 @@
 with lib;
 
 let
-  quassel = pkgs.kde4.quasselDaemon;
   cfg = config.services.quassel;
+  quassel = cfg.package;
   user = if cfg.user != null then cfg.user else "quassel";
 in
 
@@ -23,6 +23,15 @@ in
         '';
       };
 
+      package = mkOption {
+        type = types.package;
+        default = pkgs.kde4.quasselDaemon;
+        description = ''
+          The package of the quassel daemon.
+        '';
+        example = pkgs.quasselDaemon;
+      };
+
       interfaces = mkOption {
         default = [ "127.0.0.1" ];
         description = ''
