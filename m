From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added the MLDBM package to perlPackages
Date: Thu, 16 Aug 2018 01:15:46 +0000
Message-ID: <45096.patch.c74013339e3f@nixpkgs.nixlore.dev>
In-Reply-To: <45096@nixpkgs.nixlore.dev>
References: <45096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45096/commits/c74013339e3f28fa19b8cdc86d1a9ddff212df28
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a644438c5a00..d219cae5c4e2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9561,6 +9561,18 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  MLDBM = buildPerlPackage rec {
+    name = "MLDBM-2.05";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/C/CH/CHORNY/${name}.tar.gz";
+      sha256 = "586880ed0c20801abbf6734747e13e0203edefece6ebc4f20ddb5059f02a17a2";
+    };
+    meta = {
+      description = "Store multi-level Perl hash structure in single level tied hash";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   MNI-Perllib = pkgs.callPackage ../development/perl-modules/MNI {};
 
   Mo = buildPerlPackage rec {
