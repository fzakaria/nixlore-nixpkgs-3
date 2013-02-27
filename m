From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/75] mesa: the build expression is not recursive
Date: Wed, 27 Feb 2013 22:51:02 +0000
Message-ID: <343.patch.ed7087a39ba9@nixpkgs.nixlore.dev>
In-Reply-To: <343@nixpkgs.nixlore.dev>
References: <343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343/commits/ed7087a39ba95cd432ef3350eb89e074587ea6e8
X-GitHub-Login: ierton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index f3a3bfb0f201..e9e46d0c26e2 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -7,9 +7,10 @@ if ! stdenv.lib.lists.elem stdenv.system stdenv.lib.platforms.mesaPlatforms then
   throw "unsupported platform for Mesa"
 else
 
-let version = "9.0.2"; in
-
-stdenv.mkDerivation rec {
+let
+  version = "9.0.2";
+in
+stdenv.mkDerivation {
   name = "mesa-${version}";
 
   src = fetchurl {
