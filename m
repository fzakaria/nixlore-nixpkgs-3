From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eval-config.nix: Set modulePath to the path to NixOS modules
Date: Fri, 05 Jun 2015 13:35:02 +0000
Message-ID: <8189.patch.8c3e7fe0f3f0@nixpkgs.nixlore.dev>
In-Reply-To: <8189@nixpkgs.nixlore.dev>
References: <8189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8189/commits/8c3e7fe0f3f0d22f3e7cd59bfe5b9ae8faf0e4b2
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/eval-config.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index adacbd0863e3..1597361b28a2 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -22,8 +22,17 @@
   check ? true
 , prefix ? []
 , lib ? import ../../lib
-}:
+}@args: if !(builtins ? modulePath) then let
+  scope = {
+    scopedImport = newScope: scopedImport (scope // newScope);
 
+    import = scopedImport scope;
+
+    modulePath = ../modules;
+
+    builtins = builtins // (removeAttrs scope [ "builtins" ]);
+  };
+in scopedImport scope ./eval-config.nix args else
 let extraArgs_ = extraArgs; pkgs_ = pkgs; system_ = system;
     extraModules = let e = builtins.getEnv "NIXOS_EXTRA_MODULE_PATH";
                    in if e == "" then [] else [(import (builtins.toPath e))];
