From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] perlPackages.SearchXapian: init at 1.2.25.2
Date: Wed, 08 May 2019 19:50:12 +0000
Message-ID: <61158.patch.5bf92816b9a8@nixpkgs.nixlore.dev>
In-Reply-To: <61158@nixpkgs.nixlore.dev>
References: <61158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61158/commits/5bf92816b9a8b7e28fc79dc0effe69e98d8b89b7
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../perl-modules/Search-Xapian-Makefile.patch | 25 +++++++++++++++++++
 pkgs/top-level/perl-packages.nix              | 19 ++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/perl-modules/Search-Xapian-Makefile.patch

diff --git a/pkgs/development/perl-modules/Search-Xapian-Makefile.patch b/pkgs/development/perl-modules/Search-Xapian-Makefile.patch
new file mode 100644
index 000000000000..f95ea7a41ef4
--- /dev/null
+++ b/pkgs/development/perl-modules/Search-Xapian-Makefile.patch
@@ -0,0 +1,25 @@
+--- ./Makefile.PL
++++ ./Makefile.PL
+@@ -202,18 +202,21 @@
+ if ($xver !~ /^\Q$BASEVERSION\E(?:_(?:svn|git)[0-9]+)?$/) {
+     # We definitely need Xapian 1.2.x, 1.4.x, 1.5.x or 1.6.x.
+     my $no_chance = ($xver !~ /^1\.[2456]\./);
++    my $skip_automated;
+     my $msg;
+     if ($no_chance) {
+ 	$msg = "Xapian version $xver is incompatible with Search::Xapian $VERSION\n";
++        $skip_automated = 1;
+     } elsif ($BASEVERSION =~ /^1\.2\./ && $xver =~ /^1\.4\./) {
+ 	# Search::Xapian 1.2.x and xapian-core 1.4.y should work together
+ 	# (for x >= 24).
+     } else {
+ 	# We try to keep working with Xapian 1.5.x and up but no promises.
+ 	$msg = "Xapian version $xver may be incompatible with Search::Xapian $VERSION\n";
++        $skip_automated = 1;
+     }
+ 
+-    if ($ENV{AUTOMATED_TESTING}) {
++    if ($skip_automated and $ENV{AUTOMATED_TESTING}) {
+ 	# Don't let automated testers continue, as we don't want bogus failure
+ 	# reports due to builds with incompatible versions.
+ 	print $msg;
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6cd8a3f29de9..800c502b29f9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14736,6 +14736,25 @@ let
     };
   };
 
+  SearchXapian = buildPerlPackage rec {
+    pname = "Search-Xapian";
+    version = "1.2.25.2";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/O/OL/OLLY/${pname}-${version}.tar.gz";
+      sha256 = "0hpa8gi38j0ibq8af6dy69lm1bl5jnq76nsa69dbrzbr88l5m594";
+    };
+    patches = [
+      ../development/perl-modules/Search-Xapian-Makefile.patch
+    ];
+    checkInputs = [ DevelLeak ];
+    # for xapian-config
+    nativeBuildInputs = [ pkgs.xapian ];
+    meta = {
+      description = "Perl XS frontend to the Xapian C++ search library";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   SerealDecoder = buildPerlPackage {
     pname = "Sereal-Decoder";
     version = "4.007";
