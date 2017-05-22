From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirtd: remove `onShutdown` option
Date: Mon, 22 May 2017 23:58:45 +0000
Message-ID: <26008.patch.2e812e416baa@nixpkgs.nixlore.dev>
In-Reply-To: <26008@nixpkgs.nixlore.dev>
References: <26008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26008/commits/2e812e416baa175f06af2317811e98a43611baa1
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It hasn’t been influencing the module implementation for a long time.
---
 nixos/modules/rename.nix                  |  1 +
 nixos/modules/virtualisation/libvirtd.nix | 11 -----------
 2 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 3b64feeaa909..92a005c90813 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -204,6 +204,7 @@ with lib;
       "Set the option `services.xserver.displayManager.sddm.package' instead.")
     (mkRemovedOptionModule [ "fonts" "fontconfig" "forceAutohint" ] "")
     (mkRemovedOptionModule [ "fonts" "fontconfig" "renderMonoTTFAsBitmap" ] "")
+    (mkRemovedOptionModule [ "virtualisation" "libvirtd" "onShutdown" ] "")
 
     # ZSH
     (mkRenamedOptionModule [ "programs" "zsh" "enableSyntaxHighlighting" ] [ "programs" "zsh" "syntaxHighlighting" "enable" ])
diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 10a38b99f871..75362258a07b 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -84,17 +84,6 @@ in {
       '';
     };
 
-    virtualisation.libvirtd.onShutdown = mkOption {
-      type = types.enum ["shutdown" "suspend" ];
-      default = "suspend";
-      description = ''
-        When shutting down / restarting the host what method should
-        be used to gracefully halt the guests. Setting to "shutdown"
-        will cause an ACPI shutdown of each guest. "suspend" will
-        attempt to save the state of the guests ready to restore on boot.
-      '';
-    };
-
   };
 
 
