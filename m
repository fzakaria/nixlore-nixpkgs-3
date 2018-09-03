From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] geant4: limit platforms to linux
Date: Mon, 03 Sep 2018 22:51:08 +0000
Message-ID: <46019.patch.8d063d92a4c4@nixpkgs.nixlore.dev>
In-Reply-To: <46019@nixpkgs.nixlore.dev>
References: <46019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46019/commits/8d063d92a4c4337ae01590f1eff4d417ed8fb412
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/physics/geant4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
index 57d6a87b5943..7123858b8edc 100644
--- a/pkgs/development/libraries/physics/geant4/default.nix
+++ b/pkgs/development/libraries/physics/geant4/default.nix
@@ -96,6 +96,6 @@ stdenv.mkDerivation rec {
     homepage = http://www.geant4.org;
     license = licenses.g4sl;
     maintainers = with maintainers; [ tmplt ];
-    platforms = platforms.all;
+    platforms = platforms.linux;
   };
 }
