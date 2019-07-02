From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] Test::Filename:init at 0.03
Date: Tue, 02 Jul 2019 12:43:02 +0000
Message-ID: <64137.patch.db9b921bc1fd@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/db9b921bc1fd5ea66995e53056dd4e0a422f5dac
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6920b83ac9b0..3fe5c889bbc2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16872,7 +16872,35 @@ let
     };
     buildInputs = [ TestMoreUTF8 TestWarnings ];
   };
+    TestFilename = buildPerlPackage rec {
+    name = "Test-Filename-0.03";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/${name}.tar.gz";
+      sha256 = "6a450cc4c6281ed1129f32a1c0741f228967feda2e32a2915ff621c36525fcbe";
+    };
+    propagatedBuildInputs = [ PathTiny ];
+    meta = {
+      homepage = https://metacpan.org/release/Test-Filename;
+      description = "Portable filename comparison";
+      license = stdenv.lib.licenses.asl20;
+    };
+  };
+  
+  TestFilename = buildPerlPackage rec {
+    name = "Test-Filename-0.03";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DA/DAGOLDEN/${name}.tar.gz";
+      sha256 = "6a450cc4c6281ed1129f32a1c0741f228967feda2e32a2915ff621c36525fcbe";
+    };
+    propagatedBuildInputs = [ PathTiny ];
+    meta = {
+      homepage = https://metacpan.org/release/Test-Filename;
+      description = "Portable filename comparison";
+      license = stdenv.lib.licenses.asl20;
+    };
+  };
 
+  
   TestTrap = buildPerlModule rec {
     name = "Test-Trap-0.3.4";
     src = fetchurl {
