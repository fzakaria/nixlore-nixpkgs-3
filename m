From: "Matej Urbas" <matej.urbas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl::TimeDate: fixed TimeDate's getdate tests
Date: Thu, 02 Jan 2020 20:52:28 +0000
Message-ID: <76840.patch.342a990c784a@nixpkgs.nixlore.dev>
In-Reply-To: <76840@nixpkgs.nixlore.dev>
References: <76840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76840/commits/342a990c784a16c8ee81c8d7cefe0955a13150ac
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TimeDate's getdate tests use the short notation YY as the time offset. This incorrectly uses 2070 (instead of 1970) and because of this tests fail.

This change fixes tests by using YYYY notation instead.
---
 .../perl-modules/TimeDate-getdate-offset-1970.patch | 13 +++++++++++++
 pkgs/top-level/perl-packages.nix                    |  1 +
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/perl-modules/TimeDate-getdate-offset-1970.patch

diff --git a/pkgs/development/perl-modules/TimeDate-getdate-offset-1970.patch b/pkgs/development/perl-modules/TimeDate-getdate-offset-1970.patch
new file mode 100644
index 000000000000..8731c9c3e9dd
--- /dev/null
+++ b/pkgs/development/perl-modules/TimeDate-getdate-offset-1970.patch
@@ -0,0 +1,13 @@
+diff --git a/t/getdate.t b/t/getdate.t
+index 31b577b..82c5850 100755
+--- a/t/getdate.t
++++ b/t/getdate.t
+@@ -156,7 +156,7 @@ Jul 22 10:00:00 UTC 2002	     ;1027332000
+ !;
+ 
+ require Time::Local;
+-my $offset = Time::Local::timegm(0,0,0,1,0,70);
++my $offset = Time::Local::timegm(0,0,0,1,0,1970);
+ 
+ @data = split(/\n/, $data);
+ 
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a9571032053f..4fbe2fdd1d17 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19541,6 +19541,7 @@ let
       url = mirror://cpan/authors/id/G/GB/GBARR/TimeDate-2.30.tar.gz;
       sha256 = "11lf54akr9nbivqkjrhvkmfdgkbhw85sq0q4mak56n6bf542bgbm";
     };
+    patches = [ ../development/perl-modules/TimeDate-getdate-offset-1970.patch ];
   };
 
   TimeDuration = buildPerlPackage {
