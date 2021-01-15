From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtspim: init at 722
Date: Fri, 15 Jan 2021 20:22:40 +0000
Message-ID: <74999.c761178362@nixpkgs.nixlore.dev>
In-Reply-To: <74999@nixpkgs.nixlore.dev>
References: <74999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74999#issuecomment-761178362
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 734, it at least worked a month or two ago when I was using it for my Computer Architecture course last semester.

```diff
commit 
Author: Edmund Wu
Date:   Sun Nov 22 13:42:27 2020 -0500

    qtspim: 722 -> 734

diff --git a/pkgs/applications/virtualization/spim/default.nix b/pkgs/applications/virtualization/spim/default.nix
index 07c94d84d5a..595f1e90789 100644
--- a/pkgs/applications/virtualization/spim/default.nix
+++ b/pkgs/applications/virtualization/spim/default.nix
@@ -1,35 +1,40 @@
-{ mkDerivation, lib, fetchsvn, qmake, qtbase, qttools, bison, flex }:
+{ lib, mkDerivation, fetchsvn
+, flex, bison, qmake, wrapQtAppsHook
+, qtbase, qttools }:
 
 mkDerivation rec {
   pname = "QtSpim";
-  version = "722";
+  version = "734";
 
   src = fetchsvn {
     url = "https://svn.code.sf.net/p/spimsimulator/code";
     rev = version;
-    sha256 = "1hfz41ra93pdd2pri5hibl63sg9yyk12a8nhdkmgj7h9bwgqxw6b";
+    sha256 = "1c2d30xi9jvxh34pd7m5mzgp14qz0s1726gryc7ny2z6sqdjqsaa";
   };
 
   sourceRoot = "code-r${version}/QtSpim";
 
-  nativeBuildInputs = [ bison flex qmake ];
+  nativeBuildInputs = [ flex bison qmake wrapQtAppsHook ];
 
   buildInputs = [ qtbase qttools ];
 
   # Remove build artifacts from the repo
   preConfigure = ''
-    rm parser_yacc.h
-    rm parser_yacc.cpp
-    rm scanner_lex.cpp
+    sed -i \
+      -e 's@$(COPY) ''${QMAKE_FILE_PATH}/''${QMAKE_FILE_BASE}.qhc ''${QMAKE_FILE_OUT};@@g' \
+      -e 's@qcollectiongenerator@qhelpgenerator@g' \
+      QtSpim.pro
+
+    sed -i \
+      -e 's/zero_imm/is_zero_imm/g' \
+      -e 's/^int data_dir/bool data_dir/g' \
+      -e 's/^int text_dir/bool text_dir/g' \
+      -e 's/^int parse_error_occurred/bool parse_error_occurred/g' \
+      parser_yacc.cpp
 
     rm help/qtspim.qhc
   '';
 
-  # Fix bug in a generated Makefile
-  postConfigure = ''
-    substituteInPlace Makefile --replace '$(MOVE) help/qtspim.qhc help/qtspim.qhc;' ""
-  '';
-
   # Fix documentation path
   postPatch = ''
     substituteInPlace menu.cpp --replace "/usr/lib/qtspim/help/qtspim.qhc" "$out/share/qtspim/help/qtspim.qhc"
```
