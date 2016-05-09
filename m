From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] swig: stripping share/ fails, don't
Date: Mon, 09 May 2016 22:59:49 +0000
Message-ID: <15339.patch.6dcb5abbb405@nixpkgs.nixlore.dev>
In-Reply-To: <15339@nixpkgs.nixlore.dev>
References: <15339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15339/commits/6dcb5abbb40512f5be72a77c71d7453f2a333bee
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/swig/2.x.nix     | 3 +++
 pkgs/development/tools/misc/swig/3.x.nix     | 3 +++
 pkgs/development/tools/misc/swig/default.nix | 3 +++
 3 files changed, 9 insertions(+)

diff --git a/pkgs/development/tools/misc/swig/2.x.nix b/pkgs/development/tools/misc/swig/2.x.nix
index 48ba12ccd9c9..6731b86eb11b 100644
--- a/pkgs/development/tools/misc/swig/2.x.nix
+++ b/pkgs/development/tools/misc/swig/2.x.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation rec {
     ./autogen.sh
   '';
 
+  # Some files in share look like malformed executables.
+  dontStripList = [ "share/swig" ];
+
   meta = {
     description = "SWIG, an interface compiler that connects C/C++ code to higher-level languages";
 
diff --git a/pkgs/development/tools/misc/swig/3.x.nix b/pkgs/development/tools/misc/swig/3.x.nix
index 2d5358b2255f..8ccef2b379d3 100644
--- a/pkgs/development/tools/misc/swig/3.x.nix
+++ b/pkgs/development/tools/misc/swig/3.x.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation rec {
     ./autogen.sh
   '';
 
+  # Some files in share look like malformed executables.
+  dontStripList = [ "share/swig" ];
+
   meta = with stdenv.lib; {
     description = "SWIG, an interface compiler that connects C/C++ code to higher-level languages";
     homepage = http://swig.org/;
diff --git a/pkgs/development/tools/misc/swig/default.nix b/pkgs/development/tools/misc/swig/default.nix
index e10fd25d046f..0f055f1f82ea 100644
--- a/pkgs/development/tools/misc/swig/default.nix
+++ b/pkgs/development/tools/misc/swig/default.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation rec {
 
   configureFlags = "--disable-ccache";
 
+  # Some files in share look like malformed executables.
+  dontStripList = [ "share/swig" ];
+
   meta = {
     description = "Interface compiler that connects C/C++ code to higher-level languages";
 
