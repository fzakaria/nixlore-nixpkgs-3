From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] perlPackages: add Spreadsheet-XLSX-0.13
Date: Mon, 20 Apr 2015 22:04:11 +0000
Message-ID: <7492.patch.1d96f2b09e60@nixpkgs.nixlore.dev>
In-Reply-To: <7492@nixpkgs.nixlore.dev>
References: <7492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7492/commits/1d96f2b09e60fc6dbe807553f33edbffa3a74e6c
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 7d4b14aa651c..ba3e80d213b4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8182,6 +8182,15 @@ let self = _self // overrides; _self = with self; {
     propagatedBuildInputs = [ ParseRecDescent OLEStorageLight FileTemp ];
   };
 
+  SpreadsheetXLSX = buildPerlPackage rec {
+    name = "Spreadsheet-XLSX-0.13";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DM/DMOW/${name}.tar.gz";
+      sha256 = "1y2f9hzz7r6xm3ax5gcp1f5li4a4g06azzl6mz4mgdc3qb8s4xga";
+    };
+    propagatedBuildInputs = [ ArchiveZip SpreadsheetParseExcel ];
+  };
+
   SQLAbstract = buildPerlPackage {
     name = "SQL-Abstract-1.80";
     src = fetchurl {
