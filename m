From: "Aria Edmonds" <aria@ar1as.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pb_cli: 1.0 -> 2019-03-10
Date: Sat, 09 Mar 2019 19:49:24 +0000
Message-ID: <57167.patch.57bfa0c39522@nixpkgs.nixlore.dev>
In-Reply-To: <57167@nixpkgs.nixlore.dev>
References: <57167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57167/commits/57bfa0c395229e49ee623098df7563d8b9f8f101
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pb_cli/0001-eval-fix.patch | 10 ----------
 pkgs/tools/misc/pb_cli/default.nix         | 13 ++++++-------
 2 files changed, 6 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/tools/misc/pb_cli/0001-eval-fix.patch

diff --git a/pkgs/tools/misc/pb_cli/0001-eval-fix.patch b/pkgs/tools/misc/pb_cli/0001-eval-fix.patch
deleted file mode 100644
index 7188cf372977..000000000000
--- a/pkgs/tools/misc/pb_cli/0001-eval-fix.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff --git a/src/pb.sh b/src/pb.sh
-index be1e472..eb9e6f9 100755
---- a/src/pb.sh
-+++ b/src/pb.sh
-@@ -61,4 +61,4 @@ pb () {
-   esac
- }
-
--eval " ${0##*/}" "$@"
-+pb "$@"
diff --git a/pkgs/tools/misc/pb_cli/default.nix b/pkgs/tools/misc/pb_cli/default.nix
index 6fab44891c52..10fe3169bfbd 100644
--- a/pkgs/tools/misc/pb_cli/default.nix
+++ b/pkgs/tools/misc/pb_cli/default.nix
@@ -6,18 +6,16 @@ assert video -> capture != null;
 assert clipboard -> xclip != null;
 
 stdenv.mkDerivation rec {
-  name = "pb_cli-${version}";
-  version = "1.0";
+  name = "pb_cli-unstable-${version}";
+  version = "2019-03-10";
 
   src = fetchFromGitHub {
     owner = "ptpb";
     repo = "pb_cli";
-    rev  = "5242382b3d6b5c0ddaf6e4843a69746b40866e57";
-    sha256 = "0543x3377apinhxnsfq82zlp5sm8g1bf6hmsvvcwra5rsshv2ybk";
+    rev  = "6b9ce1ee45fe651d06d7c479a20026a173dd328b";
+    sha256 = "0w6a789zffvz4ixsb92q45n5s4xyx7s2l2f07972i3dajaaai8z7";
   };
 
-  patches = [ ./0001-eval-fix.patch ];
-
   buildInputs = [ makeWrapper ];
 
   liveDeps = [ jq curl ] ++ stdenv.lib.optional screenshots maim
@@ -33,8 +31,9 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "A no bullshit ptpb client";
+    description = "A no bullshit 0x0.st client";
     homepage = "https://github.com/ptpb/pb_cli";
     maintainers = [ maintainers.ar1a ];
+    license = licenses.gpl3Plus;
   };
 }
