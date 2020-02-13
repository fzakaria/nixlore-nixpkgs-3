From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] skanlite: don't set enableParallelBuilding
Date: Thu, 13 Feb 2020 11:16:57 +0000
Message-ID: <80007.patch.b7e1cdd95a38@nixpkgs.nixlore.dev>
In-Reply-To: <80007@nixpkgs.nixlore.dev>
References: <80007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80007/commits/b7e1cdd95a38501198e88d2ed9e2f0eced978ab1
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's default on

(cherry picked from commit ac96ba02701c2c5163075d2d0d2270ba39ef0e2b)
---
 pkgs/applications/office/skanlite/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/office/skanlite/default.nix b/pkgs/applications/office/skanlite/default.nix
index e5fd4ce1bd1e..d4c1df75709b 100644
--- a/pkgs/applications/office/skanlite/default.nix
+++ b/pkgs/applications/office/skanlite/default.nix
@@ -21,8 +21,6 @@ in mkDerivation rec {
     libksane
   ];
 
-  enableParallelBuilding = true;
-
   meta = with stdenv.lib; {
     description = "KDE simple image scanning application";
     homepage    = http://www.kde.org/applications/graphics/skanlite/;
