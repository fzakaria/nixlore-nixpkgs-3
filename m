From: "Ryan Orendorff" <12442942+ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] cubical agda: remove unnecessary patchShebangs
Date: Sun, 05 Jan 2020 19:13:38 +0000
Message-ID: <76994.patch.7d9b887ce2ea@nixpkgs.nixlore.dev>
In-Reply-To: <76994@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994/commits/7d9b887ce2eade358bd1d29768df43e970660b43
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/agda/cubical/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
index 517eb13b76cf..949e316fcdf4 100644
--- a/pkgs/development/libraries/agda/cubical/default.nix
+++ b/pkgs/development/libraries/agda/cubical/default.nix
@@ -17,7 +17,6 @@ mkDerivation rec {
   # compiled through the make file they provide.
   nativeBuildInputs = [ (ghcWithPackages (self: [ ])) ];
   buildPhase = ''
-    patchShebangs
     make
   '';
 
