From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix https://github.com/NixOS/nixpkgs/issues/81873
Date: Fri, 06 Mar 2020 07:58:08 +0000
Message-ID: <81876.patch.f22a91b16379@nixpkgs.nixlore.dev>
In-Reply-To: <81876@nixpkgs.nixlore.dev>
References: <81876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81876/commits/f22a91b16379758ad803742e3357e7467951c823
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/xmonad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
index 30c59b88f82f..5d1e134906d0 100644
--- a/nixos/modules/services/x11/window-managers/xmonad.nix
+++ b/nixos/modules/services/x11/window-managers/xmonad.nix
@@ -83,7 +83,7 @@ in
       session = [{
         name = "xmonad";
         start = if (cfg.config != null) then ''
-          ${xmonadBin}
+          ${xmonadBin} &
           waitPID=$!
         '' else ''
           systemd-cat -t xmonad ${xmonad}/bin/xmonad &
