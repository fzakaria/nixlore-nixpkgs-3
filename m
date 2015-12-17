From: "Igor Pashev" <pashev.igor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-crypt needs GnuPG
Date: Thu, 17 Dec 2015 08:02:06 +0000
Message-ID: <11774.patch.85375fc5fcce@nixpkgs.nixlore.dev>
In-Reply-To: <11774@nixpkgs.nixlore.dev>
References: <11774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11774/commits/85375fc5fcce0baebd35e61969a9588a26744f77
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git-crypt/default.nix   | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix b/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix
index c0acb13740a8..8e537c32313c 100644
--- a/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, openssl }:
+{ stdenv, fetchFromGitHub, openssl, gnupg1compat, makeWrapper }:
 
 stdenv.mkDerivation rec {
 
@@ -12,10 +12,11 @@ stdenv.mkDerivation rec {
     inherit name;
   };
 
-  buildInputs = [ openssl ];
+  buildInputs = [ openssl makeWrapper ];
 
   installPhase = ''
     make install PREFIX=$out
+    wrapProgram $out/bin/* --prefix PATH : ${gnupg1compat}/bin
   '';
 
   meta = with stdenv.lib; {
