From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos containers: use scopedImport
Date: Tue, 06 Oct 2015 17:34:59 +0000
Message-ID: <10258.patch.2205b3427a9f@nixpkgs.nixlore.dev>
In-Reply-To: <10258@nixpkgs.nixlore.dev>
References: <10258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10258/commits/2205b3427a9f6d8e1e65da2c07f436099f001e26
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NO working change! It is just to get feedback.

What's the proper way of using scopedImport for specifying a <nixpkgs> path
per container? Does it work at all? And if so, how? :)
---
 nixos/lib/eval-config.nix                   |  2 +-
 nixos/modules/virtualisation/containers.nix | 11 ++++++++++-
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index a87b285c5b7b..6f72a01cc0dc 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -14,7 +14,7 @@
   # be set modularly anyway.
   pkgs ? null
 , # !!! what do we gain by making this configurable?
-  baseModules ? import ../modules/module-list.nix
+  baseModules ? import <nixpkgs/nixos/modules/module-list.nix>
 , # !!! See comment about args in lib/modules.nix
   extraArgs ? {}
 , # !!! See comment about args in lib/modules.nix
diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 02cf1fe46a55..f9a732195a6e 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -146,7 +146,16 @@ in
 
           config = mkMerge
             [ (mkIf options.config.isDefined {
-                path = (import ../../lib/eval-config.nix {
+                # INFO: https://github.com/NixOS/nixpkgs/pull/2563
+                path = 
+                  let
+                    overrides = {
+                      nixPath = [ { prefix = "nixpkgs"; path = "/tmp/nixpkgs"; } ] ++ builtins.nixPath;
+                      import = fn: scopedImport overrides fn;
+                      scopedImport = attrs: fn: scopedImport (overrides // attrs) fn;
+                      builtins = builtins // overrides;
+                    };
+                  in (scopedImport overrides ../../lib/eval-config.nix {
                   inherit system;
                   modules =
                     let extraConfig =
