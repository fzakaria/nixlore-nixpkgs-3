From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt: add gvfs to system packages
Date: Tue, 15 Nov 2016 12:53:19 +0000
Message-ID: <20426.patch.80e35e606a86@nixpkgs.nixlore.dev>
In-Reply-To: <20426@nixpkgs.nixlore.dev>
References: <20426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20426/commits/80e35e606a860a81d3f07d6ca8153fa76a8bce6f
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pcmanfm-qt needs gvfs to handle virtual places, like "Computer", and "Network".
---
 nixos/modules/services/x11/desktop-managers/lxqt.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
index c385e74dbb2f..b78963855b49 100644
--- a/nixos/modules/services/x11/desktop-managers/lxqt.nix
+++ b/nixos/modules/services/x11/desktop-managers/lxqt.nix
@@ -32,6 +32,7 @@ in
     };
 
     environment.systemPackages = [
+      pkgs.gvfs
       pkgs.kde5.kwindowsystem # provides some QT5 plugins needed by lxqt-panel
       pkgs.kde5.libkscreen # provides plugins for screen management software
       pkgs.kde5.oxygen-icons5 # default icon theme
@@ -80,5 +81,7 @@ in
       "/share/lxqt"
     ];
 
+    environment.variables.GIO_EXTRA_MODULES = [ "${pkgs.gvfs}/lib/gio/modules" ];
+
   };
 }
