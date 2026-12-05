From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/72] rPackages.doubletrs: fix build
Date: Sat, 05 Dec 2026 20:28:46 +0000
Message-ID: <598093.patch.4179ff1877d9@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/4179ff1877d9abe3f00b511d9db862dd13bc4722
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202846.I66LOjZfAxWgb-gtgAQ6ippWP0Y88T6kRRe6X6CDObE@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 6032915e23ae..1cda1fd77eed 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -713,6 +713,10 @@ let
     ];
     diseq = [ pkgs.gsl ]; # for gsl-config
     diversitree = [ pkgs.gsl ]; # for gsl-config
+    doubletrs = with pkgs; [
+      cargo
+      rustc
+    ];
     drogonR = [ pkgs.pkg-config ];
     dwg2geo = with pkgs; [
       cargo
