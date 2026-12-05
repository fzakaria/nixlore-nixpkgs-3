From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/68] rPackages.ceres: fix build
Date: Sat, 05 Dec 2026 20:28:38 +0000
Message-ID: <598093.patch.ac8d9e8c5edf@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/ac8d9e8c5edfd4a5f8d57d6d6464cd002f8e104c
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202838.b8AW2sfPiVsLSZI0uK40IhPOsb3lN7TWJhgbUS_ikcA@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1845deb76ccc..0f6ecb7286a4 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -662,6 +662,10 @@ let
       cargo
       rustc
     ];
+    ceres = with pkgs; [
+      cmake
+      which
+    ];
     chebpol = [ pkgs.pkg-config ];
     churon = with pkgs; [
       cargo
