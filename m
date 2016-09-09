From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Modify readline so we can have additional patches
Date: Fri, 09 Sep 2016 12:57:40 +0000
Message-ID: <18464.patch.ed88d3d36982@nixpkgs.nixlore.dev>
In-Reply-To: <18464@nixpkgs.nixlore.dev>
References: <18464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18464/commits/ed88d3d36982be147470f1c94e65ba1fc9d172af
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/readline/6.3.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/readline/6.3.nix b/pkgs/development/libraries/readline/6.3.nix
index 80cc7e923b83..ce9f10e453d3 100644
--- a/pkgs/development/libraries/readline/6.3.nix
+++ b/pkgs/development/libraries/readline/6.3.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, ncurses }:
+{ fetchurl, stdenv, ncurses, additionalPatches ? [] }:
 
 stdenv.mkDerivation rec {
   name = "readline-6.3p08";
@@ -26,7 +26,8 @@ stdenv.mkDerivation rec {
            inherit sha256;
          };
      in
-       import ./readline-6.3-patches.nix patch);
+       import ./readline-6.3-patches.nix patch)
+    ++ additionalPatches;
 
   # Don't run the native `strip' when cross-compiling.
   dontStrip = stdenv ? cross;
