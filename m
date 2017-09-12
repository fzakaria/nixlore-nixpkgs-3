From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perlPackages.SpreadsheetReadSXC: init at 0.20
Date: Tue, 12 Sep 2017 08:18:13 +0000
Message-ID: <29265.patch.082bd37ca958@nixpkgs.nixlore.dev>
In-Reply-To: <29265@nixpkgs.nixlore.dev>
References: <29265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29265/commits/082bd37ca9584fd568fb532b309dfd6f0642d957
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 45dc93fcdcb1..a14013da6ec8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12062,6 +12062,18 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  SpreadsheetReadSXC = buildPerlPackage rec {
+    name = "Spreadsheet-ReadSXC-0.20";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TE/TERHECHTE/${name}.tar.gz";
+      sha256 = "1dimnb1a1jjkrfbvy63qxa13i3b8x9ly1j2bpr23hfs58qfdvr5j";
+    };
+    propagatedBuildInputs = [ TestMore XMLParser ArchiveZip ];
+    meta = {
+      description = "Extract OpenOffice 1.x spreadsheet data";
+    };
+  };
+
   SQLAbstract = buildPerlPackage rec {
     name = "SQL-Abstract-1.81";
     src = fetchurl {
