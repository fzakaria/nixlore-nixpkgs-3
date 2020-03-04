From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bisonpp: init at 1.21-45
Date: Wed, 04 Mar 2020 16:40:26 +0000
Message-ID: <81736.patch.0fae85298345@nixpkgs.nixlore.dev>
In-Reply-To: <81736@nixpkgs.nixlore.dev>
References: <81736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81736/commits/0fae85298345e3b4c9a0f0ccbad1996f408e86bf
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding bisonpp library (no tests included)
---
 .../tools/parsing/bisonpp/default.nix         | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++-
 2 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/parsing/bisonpp/default.nix

diff --git a/pkgs/development/tools/parsing/bisonpp/default.nix b/pkgs/development/tools/parsing/bisonpp/default.nix
new file mode 100644
index 000000000000..9ace88923a15
--- /dev/null
+++ b/pkgs/development/tools/parsing/bisonpp/default.nix
@@ -0,0 +1,23 @@
+{ stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bisonpp";
+  version = "1.21-45";
+
+  src = fetchFromGitHub {
+    owner = "jarro2783";
+    repo = "bisonpp";
+    rev = version;
+    sha256 = "0mp6cvbm2rfjwff3n9xz0gfxmdamad55nlr9f5q5dy0h6c43mh8x";
+  };
+
+  meta = with stdenv.lib; {
+    description = "The original bison++ project, brought up to date with modern compilers";
+    homepage = https://github.com/jarro2783/bisonpp;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ costrouc ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0679f2ddd73b..6fb7c08c03a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4062,7 +4062,7 @@ in
   pixd = callPackage ../tools/misc/pixd { };
 
   hey = callPackage ../tools/networking/hey { };
-  
+
   hhpc = callPackage ../tools/misc/hhpc { };
 
   hiera-eyaml = callPackage ../tools/system/hiera-eyaml { };
@@ -9805,6 +9805,8 @@ in
   bison = callPackage ../development/tools/parsing/bison { };
   yacc = bison; # TODO: move to aliases.nix
 
+  bisonpp = callPackage ../development/tools/parsing/bisonpp { };
+
   blackmagic = callPackage ../development/tools/misc/blackmagic { };
 
   bloaty = callPackage ../development/tools/bloaty { };
