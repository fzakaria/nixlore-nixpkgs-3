From: "qolii" <qoli@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Switch over to fetchFromGitHub, and update version to reflect temporary nature.
Date: Wed, 06 Mar 2019 22:31:18 +0000
Message-ID: <56996.patch.d7310a8092be@nixpkgs.nixlore.dev>
In-Reply-To: <56996@nixpkgs.nixlore.dev>
References: <56996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56996/commits/d7310a8092be5b41848af7d3ea3fda972388d476
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-git-prompt/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/shells/zsh/zsh-git-prompt/default.nix b/pkgs/shells/zsh/zsh-git-prompt/default.nix
index 3ba4144b3eb1..6ec5e816bb62 100644
--- a/pkgs/shells/zsh/zsh-git-prompt/default.nix
+++ b/pkgs/shells/zsh/zsh-git-prompt/default.nix
@@ -24,7 +24,7 @@
 # More details are in share/doc/zsh-git-prompt/README.md, once
 # installed.
 #
-{ fetchgit
+{ fetchFromGitHub
 , haskell
 , python
 , git
@@ -36,9 +36,10 @@ haskellPackages.callPackage
   ({ mkDerivation, base, HUnit, parsec, process, QuickCheck, stdenv }:
    mkDerivation rec {
      pname = "zsh-git-prompt";
-     version = "0.5";
-     src = fetchgit {
-       url = "https://github.com/starcraftman/zsh-git-prompt.git";
+     version = "0.4z";  # While we await a real 0.5 release.
+     src = fetchFromGitHub {
+       owner = "starcraftman";
+       repo = "zsh-git-prompt";
        rev = "11b83ba3b85d14c66cf2ab79faefab6d838da28e";
        sha256 = "04aylsjfb03ckw219plkzpyiq4j9g66bjxa5pa56h1p7df6pjssb";
      };
