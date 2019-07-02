From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] correcting duplicate
Date: Tue, 02 Jul 2019 12:43:03 +0000
Message-ID: <64137.patch.c013754908b7@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/c013754908b76e786ee95c62891305ee8e2486f4
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3fe5c889bbc2..2b0ccf91d145 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16872,19 +16872,6 @@ let
     };
     buildInputs = [ TestMoreUTF8 TestWarnings ];
   };
-    TestFilename = buildPerlPackage rec {
-    name = "Test-Filename-0.03";
-    src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/${name}.tar.gz";
-      sha256 = "6a450cc4c6281ed1129f32a1c0741f228967feda2e32a2915ff621c36525fcbe";
-    };
-    propagatedBuildInputs = [ PathTiny ];
-    meta = {
-      homepage = https://metacpan.org/release/Test-Filename;
-      description = "Portable filename comparison";
-      license = stdenv.lib.licenses.asl20;
-    };
-  };
   
   TestFilename = buildPerlPackage rec {
     name = "Test-Filename-0.03";
@@ -16899,7 +16886,6 @@ let
       license = stdenv.lib.licenses.asl20;
     };
   };
-
   
   TestTrap = buildPerlModule rec {
     name = "Test-Trap-0.3.4";
