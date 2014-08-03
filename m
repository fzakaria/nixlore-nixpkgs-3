From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make NIX_PATH configurable
Date: Sun, 03 Aug 2014 11:19:39 +0000
Message-ID: <3440.patch.de0ca26befe7@nixpkgs.nixlore.dev>
In-Reply-To: <3440@nixpkgs.nixlore.dev>
References: <3440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3440/commits/de0ca26befe7874e61ba4c775a703de695bd32bc
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/environment.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index 80c3e83fe812..1ce8c55bc3ac 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -14,6 +14,20 @@ in
 
 {
 
+  options = {
+    environment.nix-path = mkOption {
+      default =
+        [ "/nix/var/nix/profiles/per-user/root/channels/nixos"
+          "nixpkgs=/etc/nixos/nixpkgs"
+          "nixos-config=/etc/nixos/configuration.nix"
+        ];
+      description = ''
+        The contents of the NIX_PATH environment variable.
+      '';
+      type = types.listOf types.str;
+    };
+  };
+
   config = {
 
     environment.variables =
@@ -24,12 +38,7 @@ in
       };
 
     environment.sessionVariables =
-      { NIX_PATH =
-          [ "/nix/var/nix/profiles/per-user/root/channels/nixos"
-            "nixpkgs=/etc/nixos/nixpkgs"
-            "nixos-config=/etc/nixos/configuration.nix"
-          ];
-      };
+      { NIX_PATH = cfg.nix-path; };
 
     environment.profiles =
       [ "$HOME/.nix-profile"
