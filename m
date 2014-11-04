From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: environment: Add environment.noDefaultNixPath option.
Date: Tue, 04 Nov 2014 21:20:24 +0000
Message-ID: <4836.patch.35033b14053b@nixpkgs.nixlore.dev>
In-Reply-To: <4836@nixpkgs.nixlore.dev>
References: <4836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4836/commits/35033b14053b7e10f9cb6120e8e98b249331140f
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/environment.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index d79aff5dc553..c7b7cff5d148 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -13,6 +13,19 @@ let
 in
 
 {
+  options = {
+    environment.noDefaultNixPath = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        If enabled, the NIX_PATH environment variable will not be
+        automatically defined. This allows an custom defition
+        via environment.variables, and is especially useful when
+        installing a snapshot of nixpkgs as part of the system
+        configuration.
+      '';
+    };
+  };
 
   config = {
 
@@ -24,6 +37,7 @@ in
       };
 
     environment.sessionVariables =
+      optionalAttrs (!config.environment.noDefaultNixPath)
       { NIX_PATH =
           [ "/nix/var/nix/profiles/per-user/root/channels/nixos"
             "nixpkgs=/etc/nixos/nixpkgs"
