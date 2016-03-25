From: "Michael Phillips" <michaelalanphillips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmus: add gcc build dep for darwin
Date: Fri, 25 Mar 2016 17:00:34 +0000
Message-ID: <14204.patch.597a3898fca1@nixpkgs.nixlore.dev>
In-Reply-To: <14204@nixpkgs.nixlore.dev>
References: <14204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14204/commits/597a3898fca1a2dd5875bc6bcf37b6e4e4d37279
X-GitHub-Login: benmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cmus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/cmus/default.nix b/pkgs/applications/audio/cmus/default.nix
index 4aba1a530757..8ed591d4a5c2 100644
--- a/pkgs/applications/audio/cmus/default.nix
+++ b/pkgs/applications/audio/cmus/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, ncurses, pkgconfig
+{ stdenv, fetchFromGitHub, ncurses, pkgconfig, gcc
 
 , alsaSupport ? stdenv.isLinux, alsaLib ? null
 # simple fallback for everyone else
@@ -109,7 +109,7 @@ stdenv.mkDerivation rec {
     "CONFIG_WAV=y"
   ] ++ concatMap (a: a.flags) opts);
 
-  buildInputs = [ ncurses pkgconfig ] ++ concatMap (a: a.deps) opts;
+  buildInputs = [ ncurses pkgconfig gcc ] ++ concatMap (a: a.deps) opts;
 
   meta = {
     description = "Small, fast and powerful console music player for Linux and *BSD";
