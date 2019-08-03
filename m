From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] emacs-packages.rtags: Inherit correct version
Date: Sat, 03 Aug 2019 22:02:33 +0000
Message-ID: <65874.patch.d490bcdf0fb5@nixpkgs.nixlore.dev>
In-Reply-To: <65874@nixpkgs.nixlore.dev>
References: <65874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65874/commits/d490bcdf0fb5f02499cce77a6b862a4a5ea616a2
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 2b9e21ac13b2..5732e47bf9c2 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -182,9 +182,9 @@ let
     icicles = callPackage ../applications/editors/emacs-modes/icicles { };
 
     rtags = melpaBuild rec {
+      inherit (external.rtags) version src meta;
+
       pname = "rtags";
-      version = "2.12";
-      src = external.rtags.src;
 
       dontConfigure = true;
 
@@ -194,7 +194,6 @@ let
          :repo "andersbakken/rtags" :fetcher github
          :files ("src/*.el"))
       '';
-      inherit (external.rtags) meta;
     };
 
     lib-requires =
