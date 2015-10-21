From: "Demin Dmitriy" <demindf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgksu: fix sudo references
Date: Wed, 21 Oct 2015 22:32:59 +0000
Message-ID: <10524.patch.5f9212b0420e@nixpkgs.nixlore.dev>
In-Reply-To: <10524@nixpkgs.nixlore.dev>
References: <10524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10524/commits/5f9212b0420e5e1567b09018e6170a1140aa186b
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gksudo wasn't working because libgksu used wrong sudo file which doesn't have setuid bit
---
 pkgs/development/libraries/libgksu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libgksu/default.nix b/pkgs/development/libraries/libgksu/default.nix
index e3d64994fe2f..7bf1d7cdc713 100644
--- a/pkgs/development/libraries/libgksu/default.nix
+++ b/pkgs/development/libraries/libgksu/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
 
     # Fix some binary paths
     sed -i -e 's|/usr/bin/xauth|${xauth}/bin/xauth|g' libgksu/gksu-run-helper.c libgksu/libgksu.c
-    sed -i -e 's|/usr/bin/sudo|${sudo}/bin/sudo|g' libgksu/libgksu.c
+    sed -i -e 's|/usr/bin/sudo|/var/setuid-wrappers/sudo|g' libgksu/libgksu.c
     sed -i -e 's|/bin/su\([^d]\)|/var/setuid-wrappers/su\1|g' libgksu/libgksu.c
 
     touch NEWS README
