From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/73] fix: link share as well to fix cinnamon session
Date: Tue, 26 Nov 2019 03:10:42 +0000
Message-ID: <74242.patch.68d83e2de1f9@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/68d83e2de1f9f7b5f414331c4d86dcce3ba74f2c
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 45f1c827b20a..2ad322057fd0 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -25,7 +25,7 @@ in
     ];
 
     environment.pathsToLink = [
-
+      "/share" # TODO: https://github.com/NixOS/nixpkgs/issues/47173
     ];
 
     services.xserver.desktopManager.session = [{
