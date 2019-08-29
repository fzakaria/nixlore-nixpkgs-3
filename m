From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] zsh-history: Refactor use of `with lib`
Date: Thu, 29 Aug 2019 08:33:31 +0000
Message-ID: <67670.patch.165b47bfe48b@nixpkgs.nixlore.dev>
In-Reply-To: <67670@nixpkgs.nixlore.dev>
References: <67670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67670/commits/165b47bfe48bc2a51dfaf0056aaab7f3f400d0f2
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-history/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/shells/zsh/zsh-history/default.nix b/pkgs/shells/zsh/zsh-history/default.nix
index dd04219772a6..7da69ce89ba3 100644
--- a/pkgs/shells/zsh/zsh-history/default.nix
+++ b/pkgs/shells/zsh/zsh-history/default.nix
@@ -1,6 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, buildGoPackage }:
-
-with lib;
+{ lib, fetchFromGitHub, buildGoPackage }:
 
 buildGoPackage rec {
   pname = "zsh-history";
@@ -22,7 +20,7 @@ buildGoPackage rec {
     cp -r $out/share/zsh/completions $out/share/zsh/site-functions
   '';
 
-  meta = {
+  meta = with lib; {
     description = "A CLI to provide enhanced history for your shell";
     license = licenses.mit;
     homepage = https://github.com/b4b4r07/history;
