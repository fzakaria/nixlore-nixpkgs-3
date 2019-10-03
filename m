From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/gdm: disable wayland when modesetting is disabled
Date: Thu, 03 Oct 2019 00:19:24 +0000
Message-ID: <70295.patch.d41a2e33989e@nixpkgs.nixlore.dev>
In-Reply-To: <70295@nixpkgs.nixlore.dev>
References: <70295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70295/commits/d41a2e33989efbe3843a26b73d3c2d38ca048c1e
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably a good idea to have.
---
 nixos/modules/services/x11/display-managers/gdm.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 4830ec0030b2..f2be3bc32533 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -216,6 +216,8 @@ in
       ${optionalString (!cfg.gdm.nvidiaWayland) ''
         DRIVER=="nvidia", RUN+="${gdm}/libexec/gdm-disable-wayland"
       ''}
+      # disable Wayland when modesetting is disabled
+      IMPORT{cmdline}="nomodeset", RUN+="${gdm}/libexec/gdm-disable-wayland"
     '';
 
     systemd.user.services.dbus.wantedBy = [ "default.target" ];
