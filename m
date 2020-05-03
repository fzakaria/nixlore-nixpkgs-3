From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] steam.chrootenv: add udev
Date: Sun, 03 May 2020 08:31:14 +0000
Message-ID: <86636.patch.4142a18b6f21@nixpkgs.nixlore.dev>
In-Reply-To: <86636@nixpkgs.nixlore.dev>
References: <86636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86636/commits/4142a18b6f215fbac967f5fa28538b6d1394b32f
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed by Shadow of the Tomb Raider

(cherry picked from commit 9d4aab7880a6556f7cf5ff9e1be62da5ace7f4bd)
---
 pkgs/games/steam/chrootenv.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index d7a962104299..cb85426c23b3 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -86,6 +86,8 @@ in buildFHSUserEnv rec {
     mono
     xorg.xkeyboardconfig
     xorg.libpciaccess
+    udev # shadow of the tomb raider
+
     ## screeps dependencies
     gtk3
     dbus
