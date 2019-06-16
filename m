From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] perlPackages.TimeOut: init at 0.11
Date: Sun, 16 Jun 2019 18:06:20 +0000
Message-ID: <63230.patch.cbe1a371913d@nixpkgs.nixlore.dev>
In-Reply-To: <63230@nixpkgs.nixlore.dev>
References: <63230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63230/commits/cbe1a371913d77d590451f546487b53206bb8607
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b83e721168b7..4424727ec6b6 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18462,6 +18462,19 @@ let
     };
   };
 
+  TimeOut = buildPerlPackage rec {
+    pname = "Time-Out";
+    version = "0.11";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PA/PATL/${pname}-${version}.tar.gz";
+      sha256 = "1lhmx1x8j6z1k9vn32bcsw7g44cg22icshnnc37djlnlixlxm5lk";
+    };
+    meta = {
+      description = "Easily timeout long running operations";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   Tk = buildPerlPackage {
     pname = "Tk";
     version = "804.034";
