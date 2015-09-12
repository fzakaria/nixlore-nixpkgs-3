From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] qt54: bring back build{Docs,Examples,Test} options from qt4/qt5.3
Date: Sat, 12 Sep 2015 09:32:47 +0000
Message-ID: <9817.patch.050c4e4b102e@nixpkgs.nixlore.dev>
In-Reply-To: <9817@nixpkgs.nixlore.dev>
References: <9817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9817/commits/050c4e4b102e60c1163ac7b020d7504588fbda97
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lost in translation...?
---
 pkgs/development/libraries/qt-5/5.4/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/5.4/default.nix b/pkgs/development/libraries/qt-5/5.4/default.nix
index 136c352d1aa5..849655e40291 100644
--- a/pkgs/development/libraries/qt-5/5.4/default.nix
+++ b/pkgs/development/libraries/qt-5/5.4/default.nix
@@ -19,6 +19,9 @@
 , gnome
 
 # options
+, buildDocs ? false
+, buildExamples ? false
+, buildTests ? false
 , developerBuild ? false
 , decryptSslTraffic ? false
 }:
@@ -67,7 +70,8 @@ let
         # GNOME dependencies are not used unless gtkStyle == true
         inherit (gnome) libgnomeui GConf gnome_vfs;
         bison = bison2; # error: too few arguments to function 'int yylex(...
-        inherit developerBuild srcs version decryptSslTraffic;
+        inherit srcs version buildDocs buildExamples buildTests developerBuild
+                decryptSslTraffic;
       };
 
       connectivity = callPackage
