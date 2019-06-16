From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] perlPackages.URISmartURI: init at 0.032
Date: Sun, 16 Jun 2019 18:06:19 +0000
Message-ID: <63230.patch.c6302d4083aa@nixpkgs.nixlore.dev>
In-Reply-To: <63230@nixpkgs.nixlore.dev>
References: <63230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63230/commits/c6302d4083aa20ac27a2707c86d0f050a1fb2186
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 338e4b61ff48..b83e721168b7 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14851,6 +14851,22 @@ let
     };
   };
 
+  URISmartURI = buildPerlPackage rec {
+    pname = "URI-SmartURI";
+    version = "0.032";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/R/RK/RKITOVER/${pname}-${version}.tar.gz";
+      sha256 = "0b2grkmkbnp37q85wj7jpj5zr93vdbisgxlls2vl5q928rwln5zb";
+    };
+    checkInputs = [ TestNoWarnings TestFatal ];
+    propagatedBuildInputs = [ URI FileFindRule ListMoreUtils
+      ClassC3Componentised ClassLoad Moose ScalarListUtils namespaceclean ];
+    meta = {
+      description = "File storage backend for session data";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   SnowballNorwegian = buildPerlModule {
      pname = "Snowball-Norwegian";
      version = "1.2";
