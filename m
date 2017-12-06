From: "Patrick Lambein" <patrick@lambein.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add Darwin as a target for ddate
Date: Wed, 06 Dec 2017 10:55:01 +0000
Message-ID: <32380.patch.d469a7b83897@nixpkgs.nixlore.dev>
In-Reply-To: <32380@nixpkgs.nixlore.dev>
References: <32380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32380/commits/d469a7b838972b6e7777dc347f5f8cfad186f560
X-GitHub-Login: LambdaP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ddate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ddate/default.nix b/pkgs/tools/misc/ddate/default.nix
index 6dedb0b36a5b..cf3aa50c1798 100644
--- a/pkgs/tools/misc/ddate/default.nix
+++ b/pkgs/tools/misc/ddate/default.nix
@@ -15,6 +15,6 @@ stdenv.mkDerivation {
     description = "Discordian version of the date program";
     license = stdenv.lib.licenses.publicDomain;
     maintainers = with stdenv.lib.maintainers; [kovirobi];
-    platforms = with stdenv.lib.platforms; linux;
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
   };
 }
