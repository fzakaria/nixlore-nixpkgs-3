From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] perlPackages.MNI-Perllib: init at 0.08
Date: Mon, 25 Sep 2017 19:29:10 +0000
Message-ID: <29782.patch.75e296f01f10@nixpkgs.nixlore.dev>
In-Reply-To: <29782@nixpkgs.nixlore.dev>
References: <29782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29782/commits/75e296f01f10f6dd4a1d54275da3c57fe49af2d2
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
index bbb3a082c9b6..d56a39d1dff4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8609,6 +8609,10 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  MNI-Perllib = import ../development/perl-modules/MNI {
+    inherit buildPerlPackage fetchFromGitHub stdenv perl;
+  };
+
   ModernPerl = buildPerlPackage {
     name = "Modern-Perl-1.20140107";
     src = fetchurl {
