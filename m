From: "Mark K Gardner" <mkg@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] rename: init at 1.9
Date: Thu, 08 Feb 2018 00:16:55 +0000
Message-ID: <34719.patch.dd3109a1963d@nixpkgs.nixlore.dev>
In-Reply-To: <34719@nixpkgs.nixlore.dev>
References: <34719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34719/commits/dd3109a1963dfdbaeb29c87e85bae562ccad4e51
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix              |  1 +
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index b5c9cf94b9bd..17ab5874e5df 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -449,6 +449,7 @@
   mirrexagon = "Andrew Abbott <mirrexagon@mirrexagon.com>";
   mjanczyk = "Marcin Janczyk <m@dragonvr.pl>";
   mjp = "Mike Playle <mike@mythik.co.uk>"; # github = "MikePlayle";
+  mkg = "Mark K Gardner <mkg@vt.edu>";
   mlieberman85 = "Michael Lieberman <mlieberman85@gmail.com>";
   mmahut = "Marek Mahut <marek.mahut@gmail.com>";
   moaxcp = "John Mercier <moaxcp@gmail.com>";
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 22bb6acf81d6..ee120b8a3367 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11884,6 +11884,20 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  Rename = buildPerlPackage rec {
+    name = "rename-1.9";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PE/PEDERST/${name}.tar.gz";
+      sha256 = "183ycxqmgl333mngiiwhabr41s6k4vzi3l2fcz9sjdfk217p9i8p";
+    };
+    meta = {
+      description = "Bulk rename files according to a Perl rewrite expression";
+      homepage = http://search.cpan.org/~pederst/rename-1.9/bin/rename.PL;
+      maintainers = with maintainers; [ mkg ];
+      license = "unknown";
+    };
+  };
+
   RegexpParser = buildPerlPackage {
     name = "Regexp-Parser-0.21";
     src = fetchurl {
