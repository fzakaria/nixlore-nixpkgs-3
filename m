From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jgmenu: no need to explicitly set prefix make flag
Date: Mon, 11 May 2020 11:36:34 +0000
Message-ID: <87597.patch.3baa8c1bdcd3@nixpkgs.nixlore.dev>
In-Reply-To: <87597@nixpkgs.nixlore.dev>
References: <87597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87597/commits/3baa8c1bdcd32b73766782026bf9e14f01567908
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is automatically passed to the configure script.
---
 pkgs/applications/misc/jgmenu/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/misc/jgmenu/default.nix b/pkgs/applications/misc/jgmenu/default.nix
index 9db589b5215d..8588a05b1229 100644
--- a/pkgs/applications/misc/jgmenu/default.nix
+++ b/pkgs/applications/misc/jgmenu/default.nix
@@ -37,10 +37,6 @@ stdenv.mkDerivation rec {
     python3Packages.python
   ];
 
-  makeFlags = [
-    "prefix=${placeholder "out"}"
-  ];
-
   postFixup = ''
     wrapPythonProgramsIn "$out/lib/jgmenu"
     for f in $out/bin/jgmenu{,_run}; do
