From: "SimplyMao" <maoirymden@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/niri: support oo7 as secret service
Date: Tue, 29 Dec 2026 15:19:52 +0000
Message-ID: <608972.patch.ad4a65849051@nixpkgs.nixlore.dev>
In-Reply-To: <608972@nixpkgs.nixlore.dev>
References: <608972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608972/commits/ad4a65849051c46cbca06d45903de649982f9c4a
X-GitHub-Login: SimplyMao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229151952.jIn-CjFjwV8fGT8AiyC-M5VCMgBoyGt5eKuJrrINHDA@z>

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/programs/wayland/niri.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
index 67869517d706..4e376cce7e9a 100644
--- a/nixos/modules/programs/wayland/niri.nix
+++ b/nixos/modules/programs/wayland/niri.nix
@@ -43,7 +43,7 @@ in
 
           # Recommended by upstream
           # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
-          gnome.gnome-keyring.enable = lib.mkDefault true;
+          gnome.gnome-keyring.enable = lib.mkDefault (!config.services.oo7.enable);
         };
 
         systemd.packages = [ cfg.package ];
@@ -71,7 +71,10 @@ in
             "org.freedesktop.impl.portal.Access" = "gtk";
             "org.freedesktop.impl.portal.FileChooser" = lib.mkIf (!cfg.useNautilus) "gtk";
             "org.freedesktop.impl.portal.Notification" = "gtk";
-            "org.freedesktop.impl.portal.Secret" = "gnome-keyring";
+            "org.freedesktop.impl.portal.Secret" = [
+              "oo7-portal"
+              "gnome-keyring"
+            ];
           };
 
           # Recommended by upstream, required for screencast support
