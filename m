From: "Hugo Landau" <hlandau@devever.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Reclassify printer drivers erroneously marked as GPL
Date: Fri, 22 Feb 2019 19:34:21 +0000
Message-ID: <56218.patch.603b8c430d78@nixpkgs.nixlore.dev>
In-Reply-To: <56218@nixpkgs.nixlore.dev>
References: <56218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56218/commits/603b8c430d78b402d90f4710ce0670786c307bd3
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some CUPS printer drivers were marked as being GPL.
This changes them to reflect their actual, unfree licence.
---
 pkgs/misc/cups/drivers/brgenml1lpr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/cups/drivers/brgenml1lpr/default.nix b/pkgs/misc/cups/drivers/brgenml1lpr/default.nix
index 51ef47fe4693..2df3cfe67334 100644
--- a/pkgs/misc/cups/drivers/brgenml1lpr/default.nix
+++ b/pkgs/misc/cups/drivers/brgenml1lpr/default.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
     description = "Brother BrGenML1 LPR driver";
     homepage = http://www.brother.com;
     platforms = stdenv.lib.platforms.linux;
-    license = stdenv.lib.licenses.gpl2Plus;
+    license = stdenv.lib.licenses.unfreeRedistributable;
     maintainers = with stdenv.lib.maintainers; [ jraygauthier ];
   };
 }
