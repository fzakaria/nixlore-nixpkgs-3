From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/73] fix: use right path to cinnamon session
Date: Tue, 26 Nov 2019 03:10:36 +0000
Message-ID: <74242.patch.b418fdc12b01@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/b418fdc12b01474c87baf9064d21c4b7d0bd9231
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index c5a437c2a4c3..46ee54d0c998 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -31,7 +31,7 @@ in
       name = "cinnamon";
       bgSupport = true;
       start = ''
-        ${pkgs.runtimeShell} cinnamon-session-cinnamon &
+        ${pkgs.runtimeShell} ${pkgs.cinnamon.cinnamon-session}/bin/cinnamon-session & # cinnamon-session-cinnamon &
         # or cinnamon-session-cinnamon2d for 2d/sw-rendering. how to add?
         waitPID=$!
       '';
