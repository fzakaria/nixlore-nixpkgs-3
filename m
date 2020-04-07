From: "Souvik Sen" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.PerlIOLayers: init at 0.011
Date: Tue, 07 Apr 2020 12:48:34 +0000
Message-ID: <84600.patch.41b4ca53d59d@nixpkgs.nixlore.dev>
In-Reply-To: <84600@nixpkgs.nixlore.dev>
References: <84600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84600/commits/41b4ca53d59d381a2b114bc1929fc96dffbb2fff
X-GitHub-Login: invokesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index eb66bc88e7cb..682b0447125d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14819,6 +14819,19 @@ let
     };
   };
 
+  PerlIOLayers = buildPerlModule rec {
+    pname = "PerlIO-Layers";
+    version = "0.011";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/L/LE/LEONT/${pname}-${version}.tar.gz";
+      sha256 = "1d77e164aa5d5d24699a5479a423abdc1b07973fbe5a22d304fef2c560254b42";
+    };
+    meta = {
+      description = "Querying your filehandle's capabilities";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   PerlIOutf8_strict = buildPerlPackage {
     pname = "PerlIO-utf8_strict";
     version = "0.007";
