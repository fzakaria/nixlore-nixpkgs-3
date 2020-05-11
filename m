From: "Konstantinos Lambrou-Latreille" <koslambrou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hdt: init at 1.3.3
Date: Mon, 11 May 2020 23:00:02 +0000
Message-ID: <87634.patch.a168123d2b0e@nixpkgs.nixlore.dev>
In-Reply-To: <87634@nixpkgs.nixlore.dev>
References: <87634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87634/commits/a168123d2b0e33447632011bbeac7b824ff2e2ed
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed fetchGit to fetchFromGithubHub.
---
 pkgs/development/libraries/hdt/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/hdt/default.nix b/pkgs/development/libraries/hdt/default.nix
index b90baa08925d..16fc92b783cc 100644
--- a/pkgs/development/libraries/hdt/default.nix
+++ b/pkgs/development/libraries/hdt/default.nix
@@ -1,22 +1,20 @@
-{ stdenv, automake, autoconf, libtool, zlib, pkg-config, serd }:
+{ stdenv, fetchFromGitHub, automake, autoconf, libtool, zlib, pkg-config, serd }:
 
 stdenv.mkDerivation rec {
   pname = "hdt";
   version = "1.3.3";
 
-  src = fetchGit {
-    name = "hdt-${version}";
-    url = "https://github.com/rdfhdt/hdt-cpp.git";
-    ref = "refs/tags/v${version}";
-    rev = "b90d8a3cbb9d976c4a654d25762ee5063ff32a76";
+  src = fetchFromGitHub {
+    owner = "rdfhdt";
+    repo = "hdt-cpp";
+    rev = "v${version}";
+    sha256 = "1vsq80jnix6cy78ayag7v8ajyw7h8dqyad1q6xkf2hzz3skvr34z";
   };
 
   phases = "unpackPhase patchPhase preConfigurePhases configurePhase buildPhase installPhase";
 
   buildInputs = [ automake autoconf libtool zlib pkg-config serd ];
 
-  propogatedBuildInputs = [];
-
   patchPhase = "patchShebangs ./autogen.sh";
 
   preConfigurePhases = "./autogen.sh";
