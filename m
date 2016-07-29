From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pash: 2015-11-06 -> 2016-07-06
Date: Fri, 29 Jul 2016 00:16:58 +0000
Message-ID: <17355.patch.fbf85ce15a59@nixpkgs.nixlore.dev>
In-Reply-To: <17355@nixpkgs.nixlore.dev>
References: <17355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17355/commits/fbf85ce15a59fd4ad902f8a67701bcebc2c41f25
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/pash/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/shells/pash/default.nix b/pkgs/shells/pash/default.nix
index 0b424c897771..78d508840ba8 100644
--- a/pkgs/shells/pash/default.nix
+++ b/pkgs/shells/pash/default.nix
@@ -2,13 +2,13 @@
 
 buildDotnetPackage rec {
   baseName = "pash";
-  version = "git-2015-11-06";
+  version = "git-2016-07-06";
   
   src = fetchFromGitHub {
     owner = "Pash-Project";
     repo = "Pash";
-    rev = "50695a28eaf6c8cbfdc8ecddd91923c64e07b618";
-    sha256 = "17hs1f6ayk9qyyh1xsydk46n6na7flh2kbd36dynk86bnda5d3bn";
+    rev = "8d6a48f5ed70d64f9b49e6849b3ee35b887dc254";
+    sha256 = "0c4wa8qi1zs01p9ck171jkw0n1rsymsrhpsb42gl7warwhpmv59f";
   };
 
   preConfigure = "rm -rvf $src/Source/PashConsole/bin/*";
@@ -18,7 +18,7 @@ buildDotnetPackage rec {
   meta = with stdenv.lib; {
     description = "An open source implementation of Windows PowerShell";
     homepage = https://github.com/Pash-Project/Pash;
-    maintainers = [ maintainers.fornever ];
+    maintainers = [ maintainers.fornever maintainers.vrthra ];
     platforms = platforms.all;
     license = with licenses; [ bsd3 gpl3 ];
   };
