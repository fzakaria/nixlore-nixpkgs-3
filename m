From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] themix-import-images: remove options to disable python packages
Date: Wed, 06 May 2020 04:52:55 +0000
Message-ID: <87054.patch.b76e3bed8067@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/b76e3bed8067d3eb20830a71a4a4452089260a38
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/87054#discussion_r623845138
---
 .../misc/themix/import-images/default.nix             | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/themix/import-images/default.nix b/pkgs/applications/misc/themix/import-images/default.nix
index bfd303901d4a..8d64387d49a9 100644
--- a/pkgs/applications/misc/themix/import-images/default.nix
+++ b/pkgs/applications/misc/themix/import-images/default.nix
@@ -1,18 +1,11 @@
-{ lib, stdenv, themix-gui, python3
-, enableColorthief ? true
-, enableColorz ? true
-, enableHaishoku ? true
-}:
+{ lib, stdenv, themix-gui, python3 }:
 
 stdenv.mkDerivation rec {
   pname = "themix-import-images";
 
   inherit (themix-gui) version src;
 
-  propagatedBuildInputs = with python3.pkgs; [ pillow ]
-    ++ lib.optionals enableColorthief [ colorthief ]
-    ++ lib.optionals enableColorz [ colorz ]
-    ++ lib.optionals enableHaishoku [ haishoku ];
+  propagatedBuildInputs = with python3.pkgs; [ pillow colorthief colorz haishoku ];
 
   buildPhase = ''
     runHook preBuild
