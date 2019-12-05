From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdgmenumaker: don't use custom installPhase
Date: Thu, 05 Dec 2019 03:54:14 +0000
Message-ID: <75015.patch.328b649e11cb@nixpkgs.nixlore.dev>
In-Reply-To: <75015@nixpkgs.nixlore.dev>
References: <75015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75015/commits/328b649e11cb930981588a0e42fc9057e5ca04f7
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xdgmenumaker/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/xdgmenumaker/default.nix b/pkgs/applications/misc/xdgmenumaker/default.nix
index bd767b6c1317..56168b348596 100644
--- a/pkgs/applications/misc/xdgmenumaker/default.nix
+++ b/pkgs/applications/misc/xdgmenumaker/default.nix
@@ -30,10 +30,14 @@ python3Packages.buildPythonApplication rec {
     pygobject3
   ];
 
-  installPhase = ''
-    make install PREFIX=$out DESTDIR=
-  '';
-  
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  installFlags = [
+    "DESTDIR="
+  ];
+
   meta = with stdenv.lib; {
     description = "Command line tool that generates XDG menus for several window managers";
     homepage = https://github.com/gapan/xdgmenumaker;
