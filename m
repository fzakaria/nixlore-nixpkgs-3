From: "Robin Bate Boerop" <me@robinbb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add perl modules TestFilename, PathIteratorRule, and DistZillaPluginCheckExtraTests
Date: Wed, 11 Mar 2015 04:04:51 +0000
Message-ID: <6751.patch.174bccc9aae3@nixpkgs.nixlore.dev>
In-Reply-To: <6751@nixpkgs.nixlore.dev>
References: <6751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6751/commits/174bccc9aae3817fa831092c52fe296197f02c38
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 45 ++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 16c1f93a0982..47f30d6df304 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2844,6 +2844,21 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  DistZillaPluginCheckExtraTests = buildPerlPackage {
+    name = "Dist-Zilla-Plugin-CheckExtraTests-0.025";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/D/DA/DAGOLDEN/Dist-Zilla-Plugin-CheckExtraTests-0.025.tar.gz;
+      sha256 = "3017a481c8a810420c2724f6fa7807e9e6411f293e85dcbec3fde059d5fe7480";
+    };
+    buildInputs = [ CaptureTiny DistZilla ParamsUtil SubExporter TestRequires TryTiny ];
+    propagatedBuildInputs = [ DistZilla Filepushd Moose PathIteratorRule PathTiny namespaceautoclean ];
+    meta = {
+      homepage = https://github.com/dagolden/Dist-Zilla-Plugin-CheckExtraTests;
+      description = "Check xt tests before release";
+      license = "apache";
+    };
+  };
+
   DistZillaPluginMojibakeTests = buildPerlPackage {
     name = "Dist-Zilla-Plugin-MojibakeTests-0.5";
     src = fetchurl {
@@ -7183,6 +7198,21 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  PathIteratorRule = buildPerlPackage {
+    name = "Path-Iterator-Rule-1.008";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/D/DA/DAGOLDEN/Path-Iterator-Rule-1.008.tar.gz;
+      sha256 = "261fb71c9b44d52981e08bac552ba2a9a7a1a3b6dc77f8b20f8ddc2541567e9e";
+    };
+    buildInputs = [ Filepushd PathTiny TestDeep TestFilename ];
+    propagatedBuildInputs = [ NumberCompare TextGlob TryTiny ];
+    meta = {
+      homepage = https://github.com/dagolden/Path-Iterator-Rule;
+      description = "Iterative, recursive file finder";
+      license = "apache";
+    };
+  };
+
   PathTiny = buildPerlPackage {
     name = "Path-Tiny-0.052";
     src = fetchurl {
@@ -8971,6 +9001,21 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  TestFilename = buildPerlPackage {
+    name = "Test-Filename-0.03";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/D/DA/DAGOLDEN/Test-Filename-0.03.tar.gz;
+      sha256 = "6a450cc4c6281ed1129f32a1c0741f228967feda2e32a2915ff621c36525fcbe";
+    };
+    buildInputs = [ TestSimple TestTester ];
+    propagatedBuildInputs = [ PathTiny ];
+    meta = {
+      homepage = https://metacpan.org/release/Test-Filename;
+      description = "Portable filename comparison";
+      license = "apache";
+    };
+  };
+
   TestFileShareDir = buildPerlModule {
     name = "Test-File-ShareDir-0.3.3";
     src = fetchurl {
