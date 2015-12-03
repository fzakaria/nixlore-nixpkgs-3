From: "Timo Meijer" <timo.meijer@live.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] displayManager module: Add assertion to have at least one session
Date: Thu, 03 Dec 2015 09:36:58 +0000
Message-ID: <11425.patch.5f6be450e47e@nixpkgs.nixlore.dev>
In-Reply-To: <11425@nixpkgs.nixlore.dev>
References: <11425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11425/commits/5f6be450e47eac340288244eb9c571f16ae64b3e
X-GitHub-Login: TimoMeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index ca0832e5b0c8..762da15bca9b 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -324,6 +324,12 @@ in
 
     services.xserver.displayManager.xserverBin = "${xorg.xorgserver}/bin/X";
 
+
+    assertions = mkIf cfg.enable (singleton { 
+      assertion = cfg.displayManager.session.names != [];
+      message = "Please enable at least one desktop manager or window manager";
+    });
+
   };
 
 }
