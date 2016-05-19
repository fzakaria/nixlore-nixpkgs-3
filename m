From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] http-prompt: 0.1.1 -> 0.2.0
Date: Thu, 19 May 2016 21:36:39 +0000
Message-ID: <15563.patch.71fd927d95a4@nixpkgs.nixlore.dev>
In-Reply-To: <15563@nixpkgs.nixlore.dev>
References: <15563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15563/commits/71fd927d95a4b90480263381a409783f2d50f386
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/http-prompt/default.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/networking/http-prompt/default.nix b/pkgs/tools/networking/http-prompt/default.nix
index cd18e80f347f..ba9b8b2d7712 100644
--- a/pkgs/tools/networking/http-prompt/default.nix
+++ b/pkgs/tools/networking/http-prompt/default.nix
@@ -1,17 +1,19 @@
-{ pkgs, stdenv, fetchurl, buildPythonApplication, pythonPackages }:
+{ stdenv, fetchFromGitHub, pythonPackages, httpie }:
 
-buildPythonApplication rec {
-  version = "0.1.1";
+pythonPackages.buildPythonApplication rec {
+  version = "0.2.0";
   name = "http-prompt";
 
-  src = fetchurl {
-    url = "https://github.com/eliangcs/http-prompt/archive/v${version}.tar.gz";
-    sha256 = "1kzrg357vplfz5hk47inzfpqckf77jzbd2qlqakil8x5n7gz19mm";
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    repo = "http-prompt";
+    owner = "eliangcs";
+    sha256 = "0hgw3kx9rfdg394darms3vqcjm6xw6qrm8gnz54nahmyxnhrxnpp";
   };
 
   propagatedBuildInputs = with pythonPackages; [
     click
-    pkgs.httpie
+    httpie
     parsimonious
     prompt_toolkit
     pygments
@@ -19,7 +21,7 @@ buildPythonApplication rec {
   ];
 
   meta = with stdenv.lib; {
-    description = "an interactive command-line HTTP client featuring autocomplete and syntax highlighting";
+    description = "An interactive command-line HTTP client featuring autocomplete and syntax highlighting";
     homepage = "https://github.com/eliangcs/http-prompt";
     license = licenses.mit;
     maintainers = with maintainers; [ matthiasbeyer ];
