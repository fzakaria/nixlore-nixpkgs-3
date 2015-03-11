From: "Robin Bate Boerop" <me@robinbb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add Perl modules Testutf8, TestFileContents, and DistZillaLocaleTextDomain
Date: Wed, 11 Mar 2015 04:04:52 +0000
Message-ID: <6751.patch.7bca806f6582@nixpkgs.nixlore.dev>
In-Reply-To: <6751@nixpkgs.nixlore.dev>
References: <6751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6751/commits/7bca806f65829ba993a3fffef5b6520bb8b46f91
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 54 ++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 47f30d6df304..92179d1c91b8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2816,6 +2816,20 @@ let self = _self // overrides; _self = with self; {
     doCheck = false;
   };
 
+  DistZillaLocaleTextDomain = buildPerlPackage {
+    name = "Dist-Zilla-LocaleTextDomain-0.90";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/D/DW/DWHEELER/Dist-Zilla-LocaleTextDomain-0.90.tar.gz;
+      sha256 = "143b0273f877efe5872489b72f2395ddecc72b6682244e0298386ed0dbc0fa2a";
+    };
+    buildInputs = [ AppCmd DistZilla TestFile TestFileContents ];
+    propagatedBuildInputs = [ DistZilla EmailAddress FileFindRule IPCRun3 Moose MooseXTypesPathClass PathClass namespaceautoclean ];
+    meta = {
+      description = "Tools for managing Locale::TextDomain language catalogs";
+      license = "perl";
+    };
+  };
+
   DistZillaPluginBundleTestingMania = buildPerlPackage {
     name = "Dist-Zilla-PluginBundle-TestingMania-0.21";
     src = fetchurl {
@@ -9001,6 +9015,33 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  TestFile = buildPerlPackage {
+    name = "Test-File-1.41";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/B/BD/BDFOY/Test-File-1.41.tar.gz;
+      sha256 = "45ec1b714f64d05e34205c40b08c49549f257910e4966fa28e2ac170d5516316";
+    };
+    buildInputs = [ Testutf8 ] ;
+    meta = {
+      description = "Check file attributes";
+      license = "perl";
+    };
+  };
+
+  TestFileContents = buildPerlModule {
+    name = "Test-File-Contents-0.21";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/D/DW/DWHEELER/Test-File-Contents-0.21.tar.gz;
+      sha256 = "1b5a13f86f5df625ffd30361f628d34b0ceda80b9f39ca74bf0a4c1105828317";
+    };
+    propagatedBuildInputs = [ TextDiff ];
+    meta = {
+      homepage = http://search.cpan.org/dist/Test-File-Contents/;
+      description = "Test routines for examining the contents of files";
+      license = "perl";
+    };
+  };
+
   TestFilename = buildPerlPackage {
     name = "Test-Filename-0.03";
     src = fetchurl {
@@ -9421,6 +9462,19 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  Testutf8 = buildPerlPackage {
+    name = "Test-utf8-1.01";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/M/MA/MARKF/Test-utf8-1.01.tar.gz;
+      sha256 = "ef371b1769cd8d36d2d657e8321723d94c8f8d89e7fd7437c6648c5dc6711b7a";
+    };
+    meta = {
+      homepage = https://github.com/2shortplanks/Test-utf8/tree;
+      description = "Handy utf8 tests";
+      license = "perl";
+    };
+  };
+
   TestWarn = buildPerlPackage {
     name = "Test-Warn-0.30";
     src = fetchurl {
