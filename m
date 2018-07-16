From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] cryptominisat: add deps recommended to support "full experience"
Date: Mon, 16 Jul 2018 01:39:20 +0000
Message-ID: <43594.patch.88d65c376a18@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594/commits/88d65c376a18ae343b3fcc3ace7d2362733de1be
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/cryptominisat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/cryptominisat/default.nix b/pkgs/applications/science/logic/cryptominisat/default.nix
index 0d53dfe6721d..d1a42bd49b3f 100644
--- a/pkgs/applications/science/logic/cryptominisat/default.nix
+++ b/pkgs/applications/science/logic/cryptominisat/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, fetchpatch, cmake, python, xxd }:
+{ stdenv, fetchFromGitHub, fetchpatch, cmake, python, boost, libzip, sqlite, xxd }:
 
 stdenv.mkDerivation rec {
   name = "cryptominisat-${version}";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  buildInputs = [ python xxd ];
+  buildInputs = [ boost libzip sqlite python xxd ];
   nativeBuildInputs = [ cmake ];
 
   meta = with stdenv.lib; {
