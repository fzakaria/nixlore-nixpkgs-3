From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] steam-fonts: use for chrootenv
Date: Mon, 26 Oct 2015 18:16:06 +0000
Message-ID: <10629.patch.18ddcd284739@nixpkgs.nixlore.dev>
In-Reply-To: <10629@nixpkgs.nixlore.dev>
References: <10629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10629/commits/18ddcd28473953bfe4f416f5c0882f2040280fb0
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 5cc050f9401e..6028883c3633 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -8,6 +8,7 @@ buildFHSUserEnv {
 
   targetPkgs = pkgs: with pkgs; [
       steamPackages.steam
+      steamPackages.steam-fonts
       # Errors in output without those
       pciutils
       python2
@@ -16,8 +17,6 @@ buildFHSUserEnv {
       which
       # Needed by gdialog, including in the steam-runtime
       perl
-      # Problems with text visibility in some games
-      corefonts
     ]
     ++ lib.optional withJava   jdk
     ++ lib.optional withPrimus primus
