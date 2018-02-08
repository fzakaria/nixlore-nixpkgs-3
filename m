From: "Mark K Gardner" <mkg@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] rename: incorporated PR reviews and submission process from manual - moved from perl-packages to pkgs/tools/misc/rename - corrected license - switched to fetching from github
Date: Thu, 08 Feb 2018 00:16:57 +0000
Message-ID: <34719.patch.21cf9d8db011@nixpkgs.nixlore.dev>
In-Reply-To: <34719@nixpkgs.nixlore.dev>
References: <34719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34719/commits/21cf9d8db011c617c0cbce47ce65bff748fd2d46
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rename/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  4 ++++
 pkgs/top-level/perl-packages.nix   | 14 --------------
 3 files changed, 23 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/tools/misc/rename/default.nix

diff --git a/pkgs/tools/misc/rename/default.nix b/pkgs/tools/misc/rename/default.nix
new file mode 100644
index 000000000000..5762ae7c780d
--- /dev/null
+++ b/pkgs/tools/misc/rename/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchFromGitHub, buildPerlPackage }:
+
+buildPerlPackage rec {
+  name = "rename-${version}";
+  version = "1.9";
+  src = fetchFromGitHub {
+    owner = "pstray";
+    repo = "rename";
+    rev = "d46f1d0ced25dc5849acb5d5974a3e2e9d97d536";
+    sha256 = "0qahs1cqfaci2hdf1xncrz4k0z5skkfr43apnm3kybs7za33apzw";
+  };
+  outputs = [ "out" ];
+  meta = {
+    description = "Rename files according to a Perl rewrite expression";
+    homepage = http://search.cpan.org/~pederst/rename-1.9/bin/rename.PL;
+    maintainers = with stdenv.lib.maintainers; [ mkg ];
+    license = with stdenv.lib.licenses; [ gpl1Plus ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12b00338723a..5faab0baf5f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4400,6 +4400,10 @@ with pkgs;
     gsettings_desktop_schemas = gnome3.gsettings_desktop_schemas;
   };
 
+  rename = callPackage ../tools/misc/rename {
+    inherit (perlPackages) buildPerlPackage;
+  };
+
   renameutils = callPackage ../tools/misc/renameutils { };
 
   renderdoc = libsForQt5.callPackage ../applications/graphics/renderdoc { };
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 66359efb1166..e078cb09b29e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11884,20 +11884,6 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
-  Rename = buildPerlPackage rec {
-    name = "rename-1.9";
-    src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PEDERST/${name}.tar.gz";
-      sha256 = "183ycxqmgl333mngiiwhabr41s6k4vzi3l2fcz9sjdfk217p9i8p";
-    };
-    meta = {
-      description = "Bulk rename files according to a Perl rewrite expression";
-      homepage = http://search.cpan.org/~pederst/rename-1.9/bin/rename.PL;
-      maintainers = with maintainers; [ mkg ];
-      license = "unknown";
-    };
-  };
-
   RegexpParser = buildPerlPackage {
     name = "Regexp-Parser-0.21";
     src = fetchurl {
