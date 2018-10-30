From: =?utf-8?q?Arcadio_Rubio_Garc=C3=ADa?= <arcadio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] nixos: stumpwm: switch from package marked as broken to working quicklisp package (#40501)
Date: Tue, 30 Oct 2018 07:25:22 +0000
Message-ID: <49437.patch.a37638d46706@nixpkgs.nixlore.dev>
In-Reply-To: <49437@nixpkgs.nixlore.dev>
References: <49437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49437/commits/a37638d46706610d12c9747614fd1b8f8d35ad48
X-GitHub-Login: Malith97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit efde5fefb3a55d3aeebf69332d7d1223e4432413)
---
 nixos/modules/services/x11/window-managers/stumpwm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/stumpwm.nix b/nixos/modules/services/x11/window-managers/stumpwm.nix
index 3d3f2e0028c0..27a17178476a 100644
--- a/nixos/modules/services/x11/window-managers/stumpwm.nix
+++ b/nixos/modules/services/x11/window-managers/stumpwm.nix
@@ -15,10 +15,10 @@ in
     services.xserver.windowManager.session = singleton {
       name = "stumpwm";
       start = ''
-        ${pkgs.stumpwm}/bin/stumpwm &
+        ${pkgs.lispPackages.stumpwm}/bin/stumpwm &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.stumpwm ];
+    environment.systemPackages = [ pkgs.lispPackages.stumpwm ];
   };
 }
