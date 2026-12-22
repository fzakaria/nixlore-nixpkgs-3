From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pipewire: auto-add requred plugins from wireplumber configs
Date: Tue, 22 Dec 2026 09:24:39 +0000
Message-ID: <605929.patch.2f969739b672@nixpkgs.nixlore.dev>
In-Reply-To: <605929@nixpkgs.nixlore.dev>
References: <605929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605929/commits/2f969739b6724fe8fb1bdfa8c2410e5fe51c5151
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/desktops/pipewire/pipewire.nix  | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index 951e2e4a29c9..a8c32b02208a 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -53,8 +53,6 @@ let
     ln -s "${cfg.package.jack}/lib" "$out/lib/pipewire"
   '';
 
-  configPackages = cfg.configPackages;
-
   extraConfigPkg = pkgs.linkFarm "pipewire-extra-config" (
     concatMapAttrs
       (
@@ -75,12 +73,14 @@ let
       }
   );
 
+  configPackages =
+    cfg.configPackages
+    ++ [ extraConfigPkg ]
+    ++ optionals cfg.wireplumber.enable cfg.wireplumber.configPackages;
+
   configs = pkgs.buildEnv {
     name = "pipewire-configs";
-    paths =
-      configPackages
-      ++ [ extraConfigPkg ]
-      ++ optionals cfg.wireplumber.enable cfg.wireplumber.configPackages;
+    paths = configPackages;
     pathsToLink = [ "/share/pipewire" ];
   };
 
