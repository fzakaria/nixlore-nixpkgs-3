From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] perlPackages: add Spreadsheet-WriteExcel-2.40
Date: Mon, 20 Apr 2015 22:04:09 +0000
Message-ID: <7492.patch.856aee4f13e6@nixpkgs.nixlore.dev>
In-Reply-To: <7492@nixpkgs.nixlore.dev>
References: <7492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7492/commits/856aee4f13e6650098bfcae5152ce41c06340b71
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 62fb56b4b1ec..17551f7e2896 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8172,6 +8172,16 @@ let self = _self // overrides; _self = with self; {
     propagatedBuildInputs = [ IOStringy OLEStorageLight ];
   };
 
+  SpreadsheetWriteExcel = buildPerlPackage rec {
+    name = "Spreadsheet-WriteExcel-2.40";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JM/JMCNAMARA/${name}.tar.gz";
+      sha256 = "0zn0sqm043g8yff8x1q4bb0l6x0rkabhxvk829rkbwbchvbalmp3";
+    };
+
+    propagatedBuildInputs = [ ParseRecDescent OLEStorageLight FileTemp ];
+  };
+
   SQLAbstract = buildPerlPackage {
     name = "SQL-Abstract-1.80";
     src = fetchurl {
