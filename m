From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] llvm7: optionally use libpfm (exegesis), default off w/darwin
Date: Sun, 09 Dec 2018 05:05:32 +0000
Message-ID: <51771.patch.9932296ed8bb@nixpkgs.nixlore.dev>
In-Reply-To: <51771@nixpkgs.nixlore.dev>
References: <51771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51771/commits/9932296ed8bbbddc877583432aa0a363299f85bb
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9fe245d7e05f44d42156d3f557d257e17d3ac4f0)
---
 pkgs/development/compilers/llvm/7/llvm.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/7/llvm.nix b/pkgs/development/compilers/llvm/7/llvm.nix
index 4f540d23c9e4..67bde813feed 100644
--- a/pkgs/development/compilers/llvm/7/llvm.nix
+++ b/pkgs/development/compilers/llvm/7/llvm.nix
@@ -4,6 +4,7 @@
 , python
 , libffi
 , libbfd
+, libpfm
 , libxml2
 , ncurses
 , version
@@ -13,6 +14,7 @@
 , enableManpages ? false
 , enableSharedLibraries ? true
 , enableWasm ? true
+, enablePFM ? !stdenv.isDarwin
 }:
 
 let
@@ -36,7 +38,8 @@ in stdenv.mkDerivation (rec {
   nativeBuildInputs = [ cmake python ]
     ++ stdenv.lib.optional enableManpages python.pkgs.sphinx;
 
-  buildInputs = [ libxml2 libffi ];
+  buildInputs = [ libxml2 libffi ]
+    ++ stdenv.lib.optional enablePFM libpfm; # exegesis
 
   propagatedBuildInputs = [ ncurses zlib ];
 
