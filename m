From: "David Virgilio" <drvirgilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] add type
Date: Sat, 09 Nov 2013 01:49:22 +0000
Message-ID: <1193.patch.ecacf0a6a384@nixpkgs.nixlore.dev>
In-Reply-To: <1193@nixpkgs.nixlore.dev>
References: <1193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1193/commits/ecacf0a6a3845aab5adad77cdf2ea87fe34d1b75
X-GitHub-Login: drvirgilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/herbstluftwm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/window-managers/herbstluftwm.nix b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
index 75c332d8bac7..2d778bdca051 100644
--- a/nixos/modules/services/x11/window-managers/herbstluftwm.nix
+++ b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
@@ -9,6 +9,7 @@ in
 {
   options = {
     services.xserver.windowManager.herbstluftwm.enable = mkOption {
+      type = types.bool;
       default = false;
       example = true;
       description = "Enable the herbstluftwm window manager.";
