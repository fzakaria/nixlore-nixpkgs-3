From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.SpreadsheetRead: init at 0.74
Date: Tue, 12 Sep 2017 08:18:12 +0000
Message-ID: <29265.patch.4ae6a184148f@nixpkgs.nixlore.dev>
In-Reply-To: <29265@nixpkgs.nixlore.dev>
References: <29265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29265/commits/4ae6a184148fbca3b08297e09f5021f5cf74ca96
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3d8f7622d030..45dc93fcdcb1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12048,6 +12048,20 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  SpreadsheetRead = buildPerlPackage rec {
+    name = "Spreadsheet-Read-0.74";
+    src = fetchFromGitHub {
+      owner = "Tux";
+      repo = "Spreadsheet-Read";
+      rev = "0.74";
+      sha256 = "0bx03r4yliv1vgmcxw21v900xxhcj0sqqj3cx28g8rfsb82jf9iz";
+    };
+    propagatedBuildInputs = [ TestNoWarnings ];
+    meta = {
+      description = "Read the data from a spreadsheet";
+    };
+  };
+
   SQLAbstract = buildPerlPackage rec {
     name = "SQL-Abstract-1.81";
     src = fetchurl {
