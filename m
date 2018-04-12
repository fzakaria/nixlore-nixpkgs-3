From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/83] wxsqliteplus: use wxGTK_3
Date: Thu, 12 Apr 2018 15:55:32 +0000
Message-ID: <38858.patch.501fd4d65e32@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/501fd4d65e32c81708a1c650be97f9c09cd265f9
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wxsqliteplus/default.nix | 9 ++++++---
 pkgs/top-level/all-packages.nix                     | 4 +---
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/wxsqliteplus/default.nix b/pkgs/development/libraries/wxsqliteplus/default.nix
index 998f6a9e5f69..cd37ddadf625 100644
--- a/pkgs/development/libraries/wxsqliteplus/default.nix
+++ b/pkgs/development/libraries/wxsqliteplus/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, wxGTK, wxsqlite3, sqlite }:
+{ stdenv, fetchFromGitHub, wxGTK_3, wxsqlite3, sqlite }:
 
 stdenv.mkDerivation rec {
   name = "wxsqliteplus-${version}";
@@ -11,16 +11,19 @@ stdenv.mkDerivation rec {
     sha1 = "yr9ysviv4hbrxn900z1wz8j32frimvx1";
   };
 
-  buildInputs = [ wxGTK wxsqlite3 sqlite ];
+  buildInputs = [ wxGTK_3 wxsqlite3 sqlite ];
 
   makeFlags = [
     "LDFLAGS=-L${wxsqlite3}/lib"
   ];
 
   preBuild = ''
+    libname="$(basename ${wxsqlite3}/lib/libwxcode_gtk?u_wxsqlite3-*.so)"
+    libname="''${libname#lib}"
+    libname="''${libname%.so}"
     sed -ie 's|all: $(LIBPREFIX)wxsqlite$(LIBEXT)|all: |g' Makefile
     sed -ie 's|wxsqliteplus$(EXEEXT): $(WXSQLITEPLUS_OBJECTS) $(LIBPREFIX)wxsqlite$(LIBEXT)|wxsqliteplus$(EXEEXT):  $(WXSQLITEPLUS_OBJECTS) |g' Makefile
-    sed -ie 's|-lwxsqlite |-lwxcode_gtk2u_wxsqlite3-3.0 |g' Makefile
+    sed -ie "s|-lwxsqlite |-l$libname |g" Makefile
   '';
 
   installPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4207548f23f9..672ff623d8c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21267,9 +21267,7 @@ with pkgs;
 
   wxsqlite3 = callPackage ../development/libraries/wxsqlite3 { };
 
-  wxsqliteplus = callPackage ../development/libraries/wxsqliteplus {
-    wxGTK = wxGTK30;
-  };
+  wxsqliteplus = callPackage ../development/libraries/wxsqliteplus { };
 
   x11idle = callPackage ../tools/misc/x11idle {};
 
