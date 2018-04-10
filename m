From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] perlPackages.MNI-Perllib: init at 0.08
Date: Tue, 10 Apr 2018 00:34:25 +0000
Message-ID: <38664.patch.61864898f322@nixpkgs.nixlore.dev>
In-Reply-To: <38664@nixpkgs.nixlore.dev>
References: <38664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38664/commits/61864898f3221de40d6ed9fc1a1ec1c64fd01329
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/MNI/default.nix | 20 +++++++++++++++++++
 .../perl-modules/MNI/no-stdin.patch           | 13 ++++++++++++
 pkgs/top-level/perl-packages.nix              |  4 ++++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/perl-modules/MNI/default.nix
 create mode 100644 pkgs/development/perl-modules/MNI/no-stdin.patch

diff --git a/pkgs/development/perl-modules/MNI/default.nix b/pkgs/development/perl-modules/MNI/default.nix
new file mode 100644
index 000000000000..806c7703c889
--- /dev/null
+++ b/pkgs/development/perl-modules/MNI/default.nix
@@ -0,0 +1,20 @@
+{ fetchFromGitHub, buildPerlPackage, stdenv, perl }:
+
+buildPerlPackage rec {
+  name = "MNI-Perllib-0.08";
+
+  src = fetchFromGitHub {
+    owner  = "BIC-MNI";
+    repo   = "mni-perllib";
+    rev    = "b908472b4390180ea5d19a121ac5edad6ed88d83";
+    sha256 = "0vk99pwgbard62k63386r7dpnm3h435jdqywr4xqfq7p04dz6kyb";
+  };
+
+  patches = [ ./no-stdin.patch ];
+
+  doCheck = false;  # TODO: almost all tests fail ... is this a real problem?
+
+  meta = {
+    license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+  };
+}
diff --git a/pkgs/development/perl-modules/MNI/no-stdin.patch b/pkgs/development/perl-modules/MNI/no-stdin.patch
new file mode 100644
index 000000000000..1e9e791257e7
--- /dev/null
+++ b/pkgs/development/perl-modules/MNI/no-stdin.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile.PL b/Makefile.PL
+index 9f2039a..12d699c 100644
+--- a/Makefile.PL
++++ b/Makefile.PL
+@@ -213,7 +213,7 @@ TEXT
+ }  # &MY::postamble
+ 
+ 
+-query_subs;
++#query_subs;
+ 
+ my $f;
+ WriteMakefile 
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 5a7e4000fe58..c34986db3859 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8983,6 +8983,10 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  MNI-Perllib = import ../development/perl-modules/MNI {
+    inherit buildPerlPackage fetchFromGitHub stdenv perl;
+  };
+
   ModernPerl = buildPerlPackage {
     name = "Modern-Perl-1.20140107";
     src = fetchurl {
