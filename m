From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] graphviz: patch vimdot to lookup 'vim' in $PATH
Date: Mon, 02 Mar 2015 08:18:01 +0000
Message-ID: <6626.patch.82578aec9c3d@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/82578aec9c3d57c328ba48be81d54f53d9270780
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this it tries to run /usr/bin/vim. Patch is already accepted
upstream.

(cherry picked from commit e90d316f19763d6df43b7f8d7b74a0daef1dfda6)
---
 .../0001-vimdot-lookup-vim-in-PATH.patch      | 30 +++++++++++++++++++
 pkgs/tools/graphics/graphviz/default.nix      |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/graphics/graphviz/0001-vimdot-lookup-vim-in-PATH.patch

diff --git a/pkgs/tools/graphics/graphviz/0001-vimdot-lookup-vim-in-PATH.patch b/pkgs/tools/graphics/graphviz/0001-vimdot-lookup-vim-in-PATH.patch
new file mode 100644
index 000000000000..d5f71a4de9e5
--- /dev/null
+++ b/pkgs/tools/graphics/graphviz/0001-vimdot-lookup-vim-in-PATH.patch
@@ -0,0 +1,30 @@
+From 2008bf62e13ebe41cdad3e16f8b42f46ae393876 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Bj=C3=B8rn=20Forsman?= <bjorn.forsman@gmail.com>
+Date: Tue, 6 Jan 2015 20:39:41 +0100
+Subject: [PATCH] vimdot: lookup 'vim' in $PATH
+
+Instead of hardcoding /usr/bin/vim. Needed for NixOS (http://nixos.org), and is
+probably useful for others too.
+---
+ plugin/xlib/vimdot.sh | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/plugin/xlib/vimdot.sh b/plugin/xlib/vimdot.sh
+index 749fe6a..4e6dd4b 100755
+--- a/plugin/xlib/vimdot.sh
++++ b/plugin/xlib/vimdot.sh
+@@ -3,9 +3,9 @@
+ 
+ error() { echo "$0: $*" >&2; exit 1; }
+ 
+-editor="/usr/bin/vim"
++editor="vim"
+ 
+-if ! test -x "$editor"; then error "the \"$editor\" editor not found or not executable"; fi
++if ! test -x "$(command -v "$editor")"; then error "the \"$editor\" editor not found or not executable"; fi
+ 
+ default="noname.gv"
+ 
+-- 
+2.1.3
+
diff --git a/pkgs/tools/graphics/graphviz/default.nix b/pkgs/tools/graphics/graphviz/default.nix
index e9a552e33001..5fecd69d8026 100644
--- a/pkgs/tools/graphics/graphviz/default.nix
+++ b/pkgs/tools/graphics/graphviz/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "17l5czpvv5ilmg17frg0w4qwf89jzh2aglm9fgx0l0aakn6j7al1";
   };
 
+  patches = [ ./0001-vimdot-lookup-vim-in-PATH.patch ];
+
   buildInputs =
     [ pkgconfig libpng libjpeg expat libXaw yacc libtool fontconfig
       pango gd gts
