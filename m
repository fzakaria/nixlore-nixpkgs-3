From: "Florian Friesdorf" <flo@chaoflow.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/27] cygwin: readline bash_cv_func_sigsetjmp=missing
Date: Mon, 02 Feb 2015 15:04:21 +0000
Message-ID: <6101.patch.88ae2b5212de@nixpkgs.nixlore.dev>
In-Reply-To: <6101@nixpkgs.nixlore.dev>
References: <6101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6101/commits/88ae2b5212dec88a0e180a02be01fb6d7bf1ce10
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/readline/6.3.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/readline/6.3.nix b/pkgs/development/libraries/readline/6.3.nix
index 93e24ed0c032..f770fabb35d3 100644
--- a/pkgs/development/libraries/readline/6.3.nix
+++ b/pkgs/development/libraries/readline/6.3.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
 
   # Don't run the native `strip' when cross-compiling.
   dontStrip = stdenv ? cross;
+  bash_cv_func_sigsetjmp = if stdenv.isCygwin then "missing" else null;
 
   meta = with stdenv.lib; {
     description = "Library for interactive line editing";
