From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] added withSingular
Date: Thu, 08 Feb 2018 05:10:42 +0000
Message-ID: <34724.patch.5d9cdedfe778@nixpkgs.nixlore.dev>
In-Reply-To: <34724@nixpkgs.nixlore.dev>
References: <34724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34724/commits/5d9cdedfe7780254f4bb5d56f04a0556e97a326d
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/sage/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
index b74bcc3d6377..81167ea29573 100644
--- a/pkgs/applications/science/math/sage/default.nix
+++ b/pkgs/applications/science/math/sage/default.nix
@@ -16,6 +16,8 @@
 # - https://wiki.debian.org/DebianScience/Sage
 # - https://github.com/cschwan/sage-on-gentoo
 # - https://git.archlinux.org/svntogit/community.git/tree/trunk?h=packages/sagemath
+# Look here to see how to use host libraries instead of sage ones
+# - https://github.com/cschwan/sage-on-gentoo/blob/master/sci-mathematics/sage/sage-8.1-r2.ebuild
 
 { stdenv
 , bash
@@ -31,6 +33,7 @@
 , hevea
 , buildDocs ? false
 , optimize ? false # optimize sage to the current system (obviously impure)
+, hostSingular ? true, singular ? null
 }:
 
 stdenv.mkDerivation rec {
@@ -83,6 +86,11 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteAllInPlace src/bin/sage-env
     bash=${bash} substituteAllInPlace build/bin/sage-spkg
+  '' +
+  # sed -i "s:lib/libSingular:$(get_libdir)/libSingular:" \
+   stdenv.lib.optionalString hostSingular ''
+    # fix library path of libSingular
+    substituteInPlace src/sage/env.py --replace lib/libSingular ${singular}/lib
   '';
 
   installPhase = ''
@@ -110,7 +118,8 @@ stdenv.mkDerivation rec {
       babel-greek # optional for giac, otherwise throws a bunch of latex command not founds
       ;
     })
-  ];
+  ] ++ stdenv.lib.optional hostSingular singular
+  ;
 
   nativeBuildInputs = [ gfortran6 perl which ];
 
