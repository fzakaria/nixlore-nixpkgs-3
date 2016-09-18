From: "Nicolas Dudebout" <nicolas.dudebout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] emacs: use find to identify files to patch
Date: Sun, 18 Sep 2016 14:34:57 +0000
Message-ID: <18730.patch.9f5c5b4be837@nixpkgs.nixlore.dev>
In-Reply-To: <18730@nixpkgs.nixlore.dev>
References: <18730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18730/commits/9f5c5b4be8377fa77d1156e0b93db9a7c43a3efb
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The explicit list was not covering all the files requiring
patching (/bin/pwd was still being used), and was covering files which
did not require patching (misleading to the reader).
---
 pkgs/applications/editors/emacs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index f3488d319653..4a729ba3da3f 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -66,8 +66,8 @@ stdenv.mkDerivation rec {
     substituteInPlace lisp/international/mule-cmds.el \
       --replace /usr/share/locale ${gettext}/share/locale
 
-    for i in Makefile.in {src,lib-src,leim}/Makefile.in; do
-        substituteInPlace $i --replace /bin/pwd pwd
+    for makefile_in in $(find . -name Makefile.in -print); do
+        substituteInPlace $makefile_in --replace /bin/pwd pwd
     done
   '';
 
