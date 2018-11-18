From: "Ben Blaxill" <ben.blaxill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use global firewall.allowed rules, even with specific rules
Date: Sun, 18 Nov 2018 20:46:46 +0000
Message-ID: <50625.patch.80e057382312@nixpkgs.nixlore.dev>
In-Reply-To: <50625@nixpkgs.nixlore.dev>
References: <50625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50625/commits/80e057382312a3e659ba2b61073b4fae9dbfbd9c
X-GitHub-Login: blaxill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the firewall.allowed* rules to the "default" interface (applied to all
interfaces), instead of using them as a default value for the
firewall.interface.* attr
---
 nixos/modules/services/networking/firewall.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 86463f276c65..905f939d9523 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -508,14 +508,12 @@ in
       };
 
       interfaces = mkOption {
-        default = {
-          default = mapAttrs (name: value: cfg."${name}") commonOptions;
-        };
+        default = { };
         type = with types; attrsOf (submodule [ { options = commonOptions; } ]);
         description =
           ''
-            Interface-specific open ports. Setting this value will override
-            all values of the <literal>networking.firewall.allowed*</literal>
+            Interface-specific open ports. These values will be merged with
+            the values of the <literal>networking.firewall.allowed*</literal>
             options.
           '';
       };
@@ -531,6 +529,9 @@ in
   config = mkIf cfg.enable {
 
     networking.firewall.trustedInterfaces = [ "lo" ];
+    networking.firewall.interfaces.default =
+      mapAttrs (name: value: cfg."${name}") commonOptions //
+        cfg.interfaces.default;
 
     environment.systemPackages = [ pkgs.iptables ] ++ cfg.extraPackages;
 
