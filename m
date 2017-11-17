From: "Benjamin Saunders" <benjamin.saunders@here.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdman: d860212 -> 2017.04.02
Date: Fri, 17 Nov 2017 00:39:08 +0000
Message-ID: <31761.patch.b1fa601f17ce@nixpkgs.nixlore.dev>
In-Reply-To: <31761@nixpkgs.nixlore.dev>
References: <31761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31761/commits/b1fa601f17ce92a6d63d91748e6da17b3ae49d1e
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/documentation/stdman/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/documentation/stdman/default.nix b/pkgs/data/documentation/stdman/default.nix
index 114c8ebce980..59a7612c6aa0 100644
--- a/pkgs/data/documentation/stdman/default.nix
+++ b/pkgs/data/documentation/stdman/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "stdman-${version}";
-  version = "d860212";
+  version = "2017.04.02";
 
   src = fetchFromGitHub {
     owner = "jeaye";
     repo = "stdman";
-    rev = "d860212767ca60472e33aa3bad22a3eac834b1f8";
-    sha256 = "09c5gjhcz97ghfrv9zkgfb1wckvmqnhbzga0xidbm1ir7640di8l";
+    rev = "${version}";
+    sha256 = "1wfxd9ca8b9l976rnlhjd0sp364skfm99wxi633swwwjvhy26sgm";
   };
 
   outputDevdoc = "out";
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ curl ];
 
   meta = with stdenv.lib; {
-    description = "Formatted C++11/14 stdlib man pages (cppreference)";
+    description = "Formatted C++17 stdlib man pages (cppreference)";
     longDescription = "stdman is a tool that parses archived HTML
       files from cppreference and generates groff-formatted manual
       pages for Unix-based systems. The goal is to provide excellent
