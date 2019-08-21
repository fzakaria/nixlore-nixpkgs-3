From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 21 Aug 2019 20:57:45 +0000
Message-ID: <67217.patch.7f16f4b71b17@nixpkgs.nixlore.dev>
In-Reply-To: <67217@nixpkgs.nixlore.dev>
References: <67217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67217/commits/7f16f4b71b176c2135c41c4ac28a6259f4bacc86
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: worldofpeace <worldofpeace@protonmail.ch>
---
 .../git-and-tools/git-subrepo/default.nix     | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-subrepo/default.nix b/pkgs/applications/version-management/git-and-tools/git-subrepo/default.nix
index d1bd340cd7c4..24a1e1ac937e 100644
--- a/pkgs/applications/version-management/git-and-tools/git-subrepo/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-subrepo/default.nix
@@ -1,24 +1,29 @@
-{ stdenv, fetchFromGitHub, git, which }:
+{ stdenv, fetchFromGitHub, git, makeWrapper, which }:
 
 stdenv.mkDerivation rec {
-  name = "git-subrepo-${version}";
+  pname = "git-subrepo";
   version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "ingydotnet";
     repo = "git-subrepo";
-    rev = "${version}";
+    rev = version;
     sha256 = "05m2dm9gq2nggwnxxdyq2kjj584sn2lxk66pr1qhjxnk81awj9l7";
   };
 
+  nativeBuildInputs = [
+    makeWrapper
+    which
+  ];
+
   buildInputs = [
-    git which
+    git
   ];
 
   makeFlags = [
-    "PREFIX=$(out)"
-    "INSTALL_LIB=$(out)/bin"
-    "INSTALL_MAN=$(out)/share/man/man1"
+    "PREFIX=${placeholder ''out''}"
+    "INSTALL_LIB=${placeholder ''out''}/bin"
+    "INSTALL_MAN=${placeholder ''out''}/share/man/man1"
   ];
 
   patches = [
@@ -38,6 +43,11 @@ stdenv.mkDerivation rec {
     cp share/completion.bash "$BASH_COMP_DIR/git-subrepo"
   '';
 
+  postFixup = ''
+    wrapProgram $out/bin/git-subrepo \
+      --prefix PATH : "${git}/bin"
+  '';
+
   meta = with stdenv.lib; {
     homepage = https://github.com/ingydotnet/git-subrepo;
     description = "Git submodule alternative";
