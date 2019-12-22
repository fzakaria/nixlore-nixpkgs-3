From: "Yvar" <41924494+Yvar192@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] Fix issue pointed out in review
Date: Sun, 22 Dec 2019 17:04:40 +0000
Message-ID: <76180.patch.09b517aac154@nixpkgs.nixlore.dev>
In-Reply-To: <76180@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180/commits/09b517aac154917bdd90af1d8877bcda719b5a9a
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/misc/drivers/xp-pen-g430/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/xp-pen-g430/default.nix b/pkgs/misc/drivers/xp-pen-g430/default.nix
index 1a3dffa9bca9..79a787c707ca 100644
--- a/pkgs/misc/drivers/xp-pen-g430/default.nix
+++ b/pkgs/misc/drivers/xp-pen-g430/default.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation rec {
     description = "Driver for the XP-PEN G430 drawing tablet";
     license = licenses.unfree;
     platforms = platforms.linux;
-    maintainers = [ Yvar192 ];
+    maintainers = with maintainers; [ Yvar192 ];
   };
 }
