From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/misc/emulators/atari800/default.nix
Date: Tue, 31 Mar 2020 02:25:48 +0000
Message-ID: <83821.patch.1eb523b5d048@nixpkgs.nixlore.dev>
In-Reply-To: <83821@nixpkgs.nixlore.dev>
References: <83821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83821/commits/1eb523b5d048791581f3c53c6dc5a4da0bae6bda
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Ryan Mulligan <ryan@ryantm.com>
---
 pkgs/misc/emulators/atari800/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/atari800/default.nix b/pkgs/misc/emulators/atari800/default.nix
index 9f6093016afd..bb6323d18e01 100644
--- a/pkgs/misc/emulators/atari800/default.nix
+++ b/pkgs/misc/emulators/atari800/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec{
   src = fetchFromGitHub {
     owner = "atari800";
     repo = "atari800";
-    rev = "ATARI800_4_2_0";
+    rev = "ATARI800_${replaceChars ["."] ["_"] version}";
     sha256 = "15l08clqqayi9izrgsz9achan6gl4x57wqsc8mad3yn0xayzz3qy";
   };
 
