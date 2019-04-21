From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] nixos/deepin: fix the deepin-daemon user and group
Date: Sun, 21 Apr 2019 00:56:52 +0000
Message-ID: <59943.patch.6121a8e3b53e@nixpkgs.nixlore.dev>
In-Reply-To: <59943@nixpkgs.nixlore.dev>
References: <59943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59943/commits/6121a8e3b53e1438d02c814864ab85b230f58adc
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/deepin/deepin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
index f3dfd78d0ff5..192dec48308e 100644
--- a/nixos/modules/services/desktops/deepin/deepin.nix
+++ b/nixos/modules/services/desktops/deepin/deepin.nix
@@ -44,11 +44,11 @@
         isSystemUser = true;
       };
 
-      users.groups.dde-daemon = { };
+      users.groups.deepin-daemon = { };
 
-      users.users.dde-daemon = {
+      users.users.deepin-daemon = {
         description = "Deepin daemon user";
-        group = "dde-daemon";
+        group = "deepin-daemon";
         isSystemUser = true;
       };
     })
