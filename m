From: "Ryan Orendorff" <12442942+ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] cubical agda: function call uses lib instead of stdenv for meta
Date: Sun, 05 Jan 2020 19:13:33 +0000
Message-ID: <76994.patch.10be83101cfb@nixpkgs.nixlore.dev>
In-Reply-To: <76994@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994/commits/10be83101cfb2633f9cd7b46e16458d8bb34ec73
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alex Rice <alexrice999@hotmail.co.uk>
---
 pkgs/development/libraries/agda/cubical/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
index 77eda7ade72a..869a41b678e5 100644
--- a/pkgs/development/libraries/agda/cubical/default.nix
+++ b/pkgs/development/libraries/agda/cubical/default.nix
@@ -23,7 +23,7 @@ mkDerivation rec {
 
   sourceDirectories = [ "." ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description =
       "A cubical type theory library for use with the Agda compiler";
     license = stdenv.lib.licenses.mit;
