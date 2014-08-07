From: "Frerich Raabe" <raabe@froglogic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enable perl-libwww-perl-6.05 on OS X
Date: Thu, 07 Aug 2014 19:58:28 +0000
Message-ID: <3488.patch.c5df86fd9de8@nixpkgs.nixlore.dev>
In-Reply-To: <3488@nixpkgs.nixlore.dev>
References: <3488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3488/commits/c5df86fd9de80a0152a60fdf152d770266f755b7
X-GitHub-Login: frerich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no reason not to enable it, and doing so enables installing
git.
---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 59da67e5294e..b37ce6581cd3 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -5054,7 +5054,7 @@ let self = _self // overrides; _self = with self; {
     meta = {
       description = "The World-Wide Web library for Perl";
       license = "perl";
-      platforms = stdenv.lib.platforms.linux;
+      platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
     };
   };
 
