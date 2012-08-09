From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] boomerang: Fix prefix in dlopen().
Date: Thu, 09 Aug 2012 17:06:24 +0000
Message-ID: <94.patch.d10772ec8a4d@nixpkgs.nixlore.dev>
In-Reply-To: <94@nixpkgs.nixlore.dev>
References: <94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94/commits/d10772ec8a4d3f2bd24f663d4c317429c46389a8
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have the correct library dir in our search path, so we don't need to
prepend lib/ again.
---
 pkgs/development/tools/boomerang/default.nix       |  2 ++
 pkgs/development/tools/boomerang/dlopen_path.patch | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/tools/boomerang/dlopen_path.patch

diff --git a/pkgs/development/tools/boomerang/default.nix b/pkgs/development/tools/boomerang/default.nix
index 0f9035f9d391..eadeb51d1b39 100644
--- a/pkgs/development/tools/boomerang/default.nix
+++ b/pkgs/development/tools/boomerang/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation {
     install -vD boomerang "$out/bin/boomerang"
   '';
 
+  patches = [ ./dlopen_path.patch ];
+
   src = fetchgit {
     url = "git://github.com/aszlig/boomerang.git";
     rev = "d0b147a5dfc915a5fa8fe6c517e66a049a37bf22";
diff --git a/pkgs/development/tools/boomerang/dlopen_path.patch b/pkgs/development/tools/boomerang/dlopen_path.patch
new file mode 100644
index 000000000000..1e4bf3c75a30
--- /dev/null
+++ b/pkgs/development/tools/boomerang/dlopen_path.patch
@@ -0,0 +1,13 @@
+diff --git a/loader/BinaryFileFactory.cpp b/loader/BinaryFileFactory.cpp
+index 889a4ed..ca86765 100644
+--- a/loader/BinaryFileFactory.cpp
++++ b/loader/BinaryFileFactory.cpp
+@@ -109,7 +109,7 @@ BinaryFile* BinaryFileFactory::getInstanceFor( const char *sName ) {
+ 	
+ // Load the specific loader library
+ #ifndef _WIN32		// Cygwin, Unix/Linux
+-	libName = std::string("lib/lib") + libName;
++	libName = std::string("lib") + libName;
+ #ifdef	__CYGWIN__
+ 	libName += ".dll";		// Cygwin wants .dll, but is otherwise like Unix
+ #else
