From: "ft" <git@f-t.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/widnow-managers/xmonad: fix systemd identifier for xmonad
Date: Sat, 19 Oct 2019 23:38:35 +0000
Message-ID: <71408.patch.1390ed10e7ba@nixpkgs.nixlore.dev>
In-Reply-To: <71408@nixpkgs.nixlore.dev>
References: <71408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71408/commits/1390ed10e7ba0b62f1fc7a263b054abc780614d3
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/xmonad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
index 0e1314122767..30c59b88f82f 100644
--- a/nixos/modules/services/x11/window-managers/xmonad.nix
+++ b/nixos/modules/services/x11/window-managers/xmonad.nix
@@ -86,7 +86,7 @@ in
           ${xmonadBin}
           waitPID=$!
         '' else ''
-          ${xmonad}/bin/xmonad &
+          systemd-cat -t xmonad ${xmonad}/bin/xmonad &
           waitPID=$!
         '';
       }];
