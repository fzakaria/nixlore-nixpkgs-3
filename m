From: "Robert Danitz" <robert@advancedtelematic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl-iCal-Parser: init at 1.21
Date: Wed, 21 Feb 2018 15:36:53 +0000
Message-ID: <35276.patch.ee01a291a00b@nixpkgs.nixlore.dev>
In-Reply-To: <35276@nixpkgs.nixlore.dev>
References: <35276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35276/commits/ee01a291a00b17f14dfdc6b912accd49f1fa5e31
X-GitHub-Login: rdanitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add iCal::Parser module from CPAN.
---
 pkgs/top-level/perl-packages.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ee87a49185fd..361319b9ecf9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7043,6 +7043,18 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  iCalParser = buildPerlPackage rec {
+    name = "iCal-Parser-1.21";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/R/RI/RIXED/${name}.tar.gz";
+      sha256 = "0d7939a644a8e67017ec7239d3d9604f3986bb9a4ff80be68fe7299ebfd2270c";
+    };
+    propagatedBuildInputs = [ DateTimeFormatICal FreezeThaw IOString TextvFileasData ];
+    meta = {
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   "if" = null;
 
   # For backwards compatibility.
