From: "Patrick Lambein" <patrick@lambein.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddate: make multi-platform
Date: Wed, 06 Dec 2017 11:19:45 +0000
Message-ID: <32382.patch.337c0f7083d6@nixpkgs.nixlore.dev>
In-Reply-To: <32382@nixpkgs.nixlore.dev>
References: <32382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32382/commits/337c0f7083d6d88d008bf18ea96016ab7deafa8f
X-GitHub-Login: LambdaP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package should be able to compile on all plaforms.
This change allows Nix to install it on non-Linuxes.
---
 pkgs/tools/misc/ddate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ddate/default.nix b/pkgs/tools/misc/ddate/default.nix
index 6dedb0b36a5b..c602a4c9235e 100644
--- a/pkgs/tools/misc/ddate/default.nix
+++ b/pkgs/tools/misc/ddate/default.nix
@@ -15,6 +15,6 @@ stdenv.mkDerivation {
     description = "Discordian version of the date program";
     license = stdenv.lib.licenses.publicDomain;
     maintainers = with stdenv.lib.maintainers; [kovirobi];
-    platforms = with stdenv.lib.platforms; linux;
+    platforms = stdenv.lib.platforms.all;
   };
 }
