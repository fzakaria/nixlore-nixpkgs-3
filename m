From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] steam-chrootenv: added corefonts
Date: Fri, 12 Jun 2015 01:24:15 +0000
Message-ID: <8299.patch.a7177216c62a@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299/commits/a7177216c62a5ea626df8fc86d8ed1ff5c2b7591
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index b4542d4ed741..5cc050f9401e 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -14,8 +14,10 @@ buildFHSUserEnv {
       # Games' dependencies
       xlibs.xrandr
       which
-      # needed by gdialog, including in the steam-runtime
+      # Needed by gdialog, including in the steam-runtime
       perl
+      # Problems with text visibility in some games
+      corefonts
     ]
     ++ lib.optional withJava   jdk
     ++ lib.optional withPrimus primus
