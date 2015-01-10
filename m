From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] nixos/virtualbox: Fix setuid wrappers.
Date: Sat, 10 Jan 2015 15:14:20 +0000
Message-ID: <5690.patch.2460b4033125@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/2460b4033125356ac4350db7657aa68bc8f4ba47
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only need to have setuid-root wrappers for VBox{Headless,SDL} and
VirtualBox, otherwise VBoxManage will run as root and NOT drop
privileges!

Fixes #5283.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
(cherry picked from commit 0d71ec8a6e538943df67e43c8b1aa667eb7cf856)
---
 nixos/modules/programs/virtualbox-host.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/programs/virtualbox-host.nix b/nixos/modules/programs/virtualbox-host.nix
index 25f17e3c0607..603b25e3cfce 100644
--- a/nixos/modules/programs/virtualbox-host.nix
+++ b/nixos/modules/programs/virtualbox-host.nix
@@ -29,10 +29,7 @@ in
         setuid = true;
       };
     in map mkVboxStub [
-      "VBoxBFE"
-      "VBoxBalloonCtrl"
       "VBoxHeadless"
-      "VBoxManage"
       "VBoxSDL"
       "VirtualBox"
     ];
