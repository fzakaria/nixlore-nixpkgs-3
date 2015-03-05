From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kdm: honour xserver.tty option
Date: Thu, 05 Mar 2015 14:52:22 +0000
Message-ID: <6678.patch.7ded24cdf058@nixpkgs.nixlore.dev>
In-Reply-To: <6678@nixpkgs.nixlore.dev>
References: <6678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6678/commits/7ded24cdf058fced7a06fe079fb5ed00ce76515b
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/kdm.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/kdm.nix b/nixos/modules/services/x11/display-managers/kdm.nix
index 42eaacfe84af..f32fddee716a 100644
--- a/nixos/modules/services/x11/display-managers/kdm.nix
+++ b/nixos/modules/services/x11/display-managers/kdm.nix
@@ -4,13 +4,16 @@ with lib;
 
 let
 
-  dmcfg = config.services.xserver.displayManager;
+  xcfg = config.services.xserver;
+  dmcfg = xcfg.displayManager;
   cfg = dmcfg.kdm;
 
   inherit (pkgs.kde4) kdebase_workspace;
 
   defaultConfig =
     ''
+      [General]
+      ServerVTs=${toString xcfg.tty}
       [Shutdown]
       HaltCmd=${config.systemd.package}/sbin/shutdown -h now
       RebootCmd=${config.systemd.package}/sbin/shutdown -r now
