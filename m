From: "Andreas Wiese" <aw-devel@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/window-managers: actually add evilwm to default.nix
Date: Thu, 15 Mar 2018 09:24:02 +0000
Message-ID: <37084.patch.c7e1dff94e1f@nixpkgs.nixlore.dev>
In-Reply-To: <37084@nixpkgs.nixlore.dev>
References: <37084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37084/commits/c7e1dff94e1f1c60d6d3b01a41f3fda874bbcf9a
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 1f2b938 introduced a module for evilwm as a window-manager, but
did not actually add this module to window-manager's default.nix which
renders it useless.
---
 nixos/modules/services/x11/window-managers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 25ba95fccd75..bc420831ad83 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -12,6 +12,7 @@ in
     ./afterstep.nix
     ./bspwm.nix
     ./dwm.nix
+    ./evilwm.nix
     ./exwm.nix
     ./fluxbox.nix
     ./fvwm.nix
