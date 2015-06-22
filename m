From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] perlPackages: multiple inits and updates
Date: Mon, 22 Jun 2015 22:14:07 +0000
Message-ID: <8465.patch.9d0d75f15e97@nixpkgs.nixlore.dev>
In-Reply-To: <8465@nixpkgs.nixlore.dev>
References: <8465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8465/commits/9d0d75f15e9799201d1086cfe15de9c244c787eb
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added derivations:

 - ClassTiny 1.001
 - DBIxIntrospector 0.001005
 - DateTimeFormatSQLite 0.11
 - FileShareDirProjectDistDir 1.000007
 - PathFindDev 0.5.2
 - PathIsDev 1.001002
 - TestRoo 1.004
 - TextBrew 0.02

Updated derivations:

 - ConfigINI 0.020 → 0.025
 - ConfigMVP 2.200007 → 2.200010
 - ConfigMVPReaderINI 2.101462 → 2.101463
 - DBIxClassCandy 0.002104 → 0.004000
 - DBIxClassHelpers 2.016005 → 2.028000
 - MixinLinewise 0.004 → 0.108
 - ModuleBuild 0.4005 → 0.4214
 - MooseXAppCmd 0.27 → 0.31,
 - PPI 1.215 → 1.220
 - PPIxRegexp 0.036 → 0.040
 - ParamsValidate 1.08 → 1.19
 - PerlCritic 1.121 → 1.125
 - PerlIOutf8_strict 0.005 → 0.006
 - PodElemental 0.103000 → 0.103004,
 - PodElementalPerlMunger 0.093332 → 0.200002,
 - PodEventual 0.093330 → 0.094001
 - PodSpell 1.01 → 1.17
 - PodWeaver 4.004 → 4.012
 - Readonly 1.03 → 2.00
 - SoftwareLicense 0.103005 → 0.103010
 - namespaceautoclean 0.20 → 0.26

Also added myself as maintainer for the above packages.
---
 pkgs/top-level/perl-packages.nix | 343 +++++++++++++++++++++++--------
 1 file changed, 252 insertions(+), 91 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 362aa821ca6f..842aca996b09 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1445,6 +1445,20 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  ClassTiny = buildPerlPackage {
+    name = "Class-Tiny-1.001";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/D/DA/DAGOLDEN/Class-Tiny-1.001.tar.gz;
+      sha256 = "122781cf673d54ca7db402946f54d566c5ca96bb0c61185446fbbf76dd9c053e";
+    };
+    meta = {
+      homepage = https://github.com/dagolden/Class-Tiny;
+      description = "Minimalist class construction";
+      maintainers = with maintainers; [ rycee ];
+      license = stdenv.lib.licenses.asl20;
+    };
+  };
+
   ClassThrowable = buildPerlPackage {
     name = "Class-Throwable-0.11";
     src = fetchurl {
@@ -1614,44 +1628,47 @@ let self = _self // overrides; _self = with self; {
   };
 
   ConfigINI = buildPerlPackage {
-    name = "Config-INI-0.020";
+    name = "Config-INI-0.025";
     src = fetchurl {
-      url = mirror://cpan/authors/id/R/RJ/RJBS/Config-INI-0.020.tar.gz;
-      sha256 = "0ef298da75e3a7becd1f358422cea621c5cf0420278aa6a1bdd2dd14efe07bc9";
+      url = mirror://cpan/authors/id/R/RJ/RJBS/Config-INI-0.025.tar.gz;
+      sha256 = "628bf76d5b91f89dde22d4813ec033026ebf71b772bb61ccda909da00c869732";
     };
-    propagatedBuildInputs = [ IOString MixinLinewise ];
+    propagatedBuildInputs = [ MixinLinewise ];
     meta = {
       homepage = https://github.com/rjbs/Config-INI;
       description = "Simple .ini-file format";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
 
   ConfigMVP = buildPerlPackage {
-    name = "Config-MVP-2.200007";
+    name = "Config-MVP-2.200010";
     src = fetchurl {
-      url = mirror://cpan/authors/id/R/RJ/RJBS/Config-MVP-2.200007.tar.gz;
-      sha256 = "10hc8v22mv56wqi6drpl4pw3r8y3xrgh80ayrb2gir80ah9s5bvi";
+      url = mirror://cpan/authors/id/R/RJ/RJBS/Config-MVP-2.200010.tar.gz;
+      sha256 = "bfb5870452a12ead4d3fd485045d1fa92b2a11741c3b93b61eb43f3dcbd6099b";
     };
     buildInputs = [ TestFatal ];
-    propagatedBuildInputs = [ ClassLoad Moose MooseXOneArgNew ParamsUtil RoleHasMessage RoleIdentifiable Throwable TieIxHash TryTiny ];
+    propagatedBuildInputs = [ ClassLoad ModulePluggable Moose MooseXOneArgNew ParamsUtil RoleHasMessage RoleIdentifiable Throwable TieIxHash TryTiny ];
     meta = {
       homepage = https://github.com/rjbs/config-mvp;
       description = "Multivalue-property package-oriented configuration";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
 
   ConfigMVPReaderINI = buildPerlPackage {
-    name = "Config-MVP-Reader-INI-2.101462";
+    name = "Config-MVP-Reader-INI-2.101463";
     src = fetchurl {
-      url = mirror://cpan/authors/id/R/RJ/RJBS/Config-MVP-Reader-INI-2.101462.tar.gz;
-      sha256 = "cd113c3361cfb468655cfcd7b4747b50f990db2cb9452f5d8ffa409422d7df9f";
+      url = mirror://cpan/authors/id/R/RJ/RJBS/Config-MVP-Reader-INI-2.101463.tar.gz;
+      sha256 = "69a916bf3711ebc9e7d4caaa70f3c695e918b93a5923958773303e0da0b6d445";
     };
     propagatedBuildInputs = [ ConfigINI ConfigMVP Moose ];
     meta = {
       homepage = https://github.com/rjbs/Config-MVP-Reader-INI;
       description = "An MVP config reader for .ini files";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -2132,6 +2149,7 @@ let self = _self // overrides; _self = with self; {
       url = mirror://cpan/authors/id/R/RJ/RJBS/Data-Section-0.101622.tar.gz;
       sha256 = "33613e5daf0791fc2c5878fd82ef260e944b1e1fa205bcc753c31c62f5b7c7d3";
     };
+    buildInputs = [ TestPod TestPodCoverage ];
     propagatedBuildInputs = [ MROCompat SubExporter ];
     meta = {
       homepage = https://github.com/rjbs/data-section;
@@ -2381,6 +2399,20 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  DateTimeFormatSQLite = buildPerlPackage {
+    name = "DateTime-Format-SQLite-0.11";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/C/CF/CFAERBER/DateTime-Format-SQLite-0.11.tar.gz;
+      sha256 = "cc1f4e0ae1d39b0d4c3dddccfd7423c77c67a70950c4b5ecabf8ca553ab294b4";
+    };
+    propagatedBuildInputs = [ DateTime DateTimeFormatBuilder ];
+    meta = {
+      description = "Parse and format SQLite dates and times";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   DateTimeFormatStrptime = buildPerlPackage {
     name = "DateTime-Format-Strptime-1.56";
     src = fetchurl {
@@ -2575,15 +2607,18 @@ let self = _self // overrides; _self = with self; {
   };
 
   DBIxClassCandy = buildPerlPackage {
-    name = "DBIx-Class-Candy-0.002104";
+    name = "DBIx-Class-Candy-0.004000";
     src = fetchurl {
-      url = mirror://cpan/authors/id/F/FR/FREW/DBIx-Class-Candy-0.002104.tar.gz;
-      sha256 = "0b0fsm3waqm43qmhcynb2s6p8hi9yr41p9c4c5aq6l58x3xwvp34";
+      url = mirror://cpan/authors/id/F/FR/FREW/DBIx-Class-Candy-0.004000.tar.gz;
+      sha256 = "01e5a23f4f757aa53361cc7108ae90896ae690b6096b642ce99cbc25d50b2ff9";
     };
-    propagatedBuildInputs = [ TestDeep TestFatal DBIxClass LinguaENInflect StringCamelCase ];
+    buildInputs = [ TestDeep TestFatal ];
+    propagatedBuildInputs = [ DBIxClass LinguaENInflect MROCompat StringCamelCase SubExporter namespaceclean ];
     meta = {
+      homepage = https://github.com/frioux/DBIx-Class-Candy;
       description = "Sugar for your favorite ORM, DBIx::Class";
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
     };
   };
 
@@ -2611,15 +2646,18 @@ let self = _self // overrides; _self = with self; {
   };
 
   DBIxClassHelpers = buildPerlPackage {
-    name = "DBIx-Class-Helpers-2.016005";
+    name = "DBIx-Class-Helpers-2.028000";
     src = fetchurl {
-      url = mirror://cpan/authors/id/F/FR/FREW/DBIx-Class-Helpers-2.016005.tar.gz;
-      sha256 = "0nkskc0h284l2q3m33553i8g4pr1kcx7vmwz8bi1kmga16bs7nqk";
+      url = mirror://cpan/authors/id/F/FR/FREW/DBIx-Class-Helpers-2.028000.tar.gz;
+      sha256 = "8e70c738dd76f05cf7b5c76d60187364deb390f08b5036f0e740c67804a83c9e";
     };
-    propagatedBuildInputs = [ DBIxClassCandy TestDeep CarpClan DBDSQLite ];
+    buildInputs = [ DBDSQLite DateTimeFormatSQLite TestDeep TestFatal TestRoo aliased ];
+    propagatedBuildInputs = [ CarpClan DBIxClass DBIxClassCandy DBIxIntrospector LinguaENInflect ModuleRuntime SafeIsa StringCamelCase SubExporterProgressive TextBrew TryTiny namespaceclean ];
     meta = {
+      homepage = https://github.com/frioux/DBIx-Class-Helpers;
       description = "Simplify the common case stuff for DBIx::Class";
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
     };
   };
 
@@ -2667,6 +2705,22 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  DBIxIntrospector = buildPerlPackage {
+    name = "DBIx-Introspector-0.001005";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/F/FR/FREW/DBIx-Introspector-0.001005.tar.gz;
+      sha256 = "96a94d2cc690c1fa8fd34113e3b084bf2a469a323a9780285aef92ddc381e63a";
+    };
+    buildInputs = [ DBDSQLite TestRoo ];
+    propagatedBuildInputs = [ DBI Moo ];
+    meta = {
+      homepage = https://github.com/frioux/DBIx-Introspector;
+      description = "Detect what database you are connected to";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   DBIxSimple = buildPerlPackage {
     name = "DBIx-Simple-1.35";
     src = fetchurl {
@@ -3947,6 +4001,22 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  FileShareDirProjectDistDir = buildPerlPackage {
+    name = "File-ShareDir-ProjectDistDir-1.000007";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/K/KE/KENTNL/File-ShareDir-ProjectDistDir-1.000007.tar.gz;
+      sha256 = "4bfc30d73436c9115f1dc159c037b64e9997c1ba90b3541dab11a1401c45017e";
+    };
+    buildInputs = [ ClassTiny ];
+    propagatedBuildInputs = [ FileShareDir PathFindDev PathIsDev PathTiny SubExporter ];
+    meta = {
+      homepage = https://github.com/kentnl/File-ShareDir-ProjectDistDir;
+      description = "Simple set-and-forget using of a '/share' directory in your projects root";
+      maintainers = with maintainers; [ rycee ];
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   FilesysNotifySimple = buildPerlPackage {
     name = "Filesys-Notify-Simple-0.08";
     src = fetchurl {
@@ -5689,15 +5759,16 @@ let self = _self // overrides; _self = with self; {
   };
 
   MixinLinewise = buildPerlPackage {
-    name = "Mixin-Linewise-0.004";
+    name = "Mixin-Linewise-0.108";
     src = fetchurl {
-      url = mirror://cpan/authors/id/R/RJ/RJBS/Mixin-Linewise-0.004.tar.gz;
-      sha256 = "7a50d171850d3e0dde51e041eecd40abc68396ea822baa4381951a7710833dd9";
+      url = mirror://cpan/authors/id/R/RJ/RJBS/Mixin-Linewise-0.108.tar.gz;
+      sha256 = "7df20678474c0973930a472b0c55e3f8e85b7790b68ab18ef618f9c453c8aef2";
     };
-    propagatedBuildInputs = [ IOString SubExporter ];
+    propagatedBuildInputs = [ PerlIOutf8_strict SubExporter ];
     meta = {
       homepage = https://github.com/rjbs/mixin-linewise;
       description = "Write your linewise code for handles; this does the rest";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -5717,14 +5788,15 @@ let self = _self // overrides; _self = with self; {
   };
 
   ModuleBuild = buildPerlPackage {
-    name = "Module-Build-0.4005";
+    name = "Module-Build-0.4214";
     src = fetchurl {
-      url = mirror://cpan/authors/id/L/LE/LEONT/Module-Build-0.4005.tar.gz;
-      sha256 = "eb2522507251550f459c11223ea6d86b34f1dee9b3e3928d0d6a0497505cb7ef";
+      url = mirror://cpan/authors/id/L/LE/LEONT/Module-Build-0.4214.tar.gz;
+      sha256 = "c579488918cf4db84954a550c475272b3c25f5100c739339e91a65d7c055dc3f";
     };
-    buildInputs = [ CPANMeta ExtUtilsCBuilder ];
+    buildInputs = [ CPANMeta ];
     meta = {
       description = "Build and install Perl modules";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -6085,18 +6157,18 @@ let self = _self // overrides; _self = with self; {
   };
 
   MooseXAppCmd = buildPerlPackage {
-    name = "MooseX-App-Cmd-0.27";
+    name = "MooseX-App-Cmd-0.31";
     src = fetchurl {
-      url = mirror://cpan/authors/id/M/MJ/MJGARDNER/MooseX-App-Cmd-0.27.tar.gz;
-      sha256 = "18wf8xmp0b8g76rlkmzw9m026w0l5k972w3z9xcskwqmg9p0wg3k";
+      url = mirror://cpan/authors/id/E/ET/ETHER/MooseX-App-Cmd-0.31.tar.gz;
+      sha256 = "0c35953b9a54062b3a2b1238f559f9cc1cefde9203a618f8c686d0297b53da28";
     };
-    buildInputs = [ MooseXConfigFromFile TestOutput YAML MouseXGetOpt ];
-    propagatedBuildInputs = [ AppCmd GetoptLongDescriptive Moose AnyMoose MooseXConfigFromFile MooseXGetopt MooseXHasOptions MooseXMarkAsMethods Testuseok ];
+    buildInputs = [ TestOutput YAML ];
+    propagatedBuildInputs = [ AppCmd GetoptLongDescriptive Moose MooseXGetopt namespaceautoclean ];
     meta = {
-      homepage = http://metacpan.org/release/MooseX-App-Cmd;
+      homepage = https://github.com/moose/MooseX-App-Cmd;
       description = "Mashes up MooseX::Getopt and App::Cmd";
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ ocharles ];
+      maintainers = with maintainers; [ ocharles rycee ];
       platforms   = stdenv.lib.platforms.unix;
     };
   };
@@ -6777,16 +6849,17 @@ let self = _self // overrides; _self = with self; {
   };
 
   namespaceautoclean = buildPerlPackage {
-    name = "namespace-autoclean-0.20";
+    name = "namespace-autoclean-0.26";
     src = fetchurl {
-      url = mirror://cpan/authors/id/E/ET/ETHER/namespace-autoclean-0.20.tar.gz;
-      sha256 = "42a199314d07b7a29044d6072529ca53037c75a43550193b1586bd19c690a05f";
+      url = mirror://cpan/authors/id/E/ET/ETHER/namespace-autoclean-0.26.tar.gz;
+      sha256 = "c0f805acd3b565c611324b7bde20d32f6ffc31afefc5b8e52f54994802594d43";
     };
     buildInputs = [ ModuleBuildTiny TestRequires ];
     propagatedBuildInputs = [ BHooksEndOfScope SubIdentify namespaceclean ];
     meta = {
       homepage = https://github.com/moose/namespace-autoclean;
       description = "Keep imports out of your namespace";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -7308,16 +7381,17 @@ let self = _self // overrides; _self = with self; {
   };
 
   ParamsValidate = buildPerlModule {
-    name = "Params-Validate-1.08";
+    name = "Params-Validate-1.19";
     src = fetchurl {
-      url = mirror://cpan/authors/id/D/DR/DROLSKY/Params-Validate-1.08.tar.gz;
-      sha256 = "0641hbz5bx6jnk8dx2djnkd67fh7h1zx6x1bgmivkrh2yky9ch6h";
+      url = mirror://cpan/authors/id/D/DR/DROLSKY/Params-Validate-1.19.tar.gz;
+      sha256 = "cf8a4d76a06f02c1e96b85e331ad0acc62d9ac68bce15bfc375bc1f9e59a775c";
     };
-    buildInputs = [ TestFatal ];
+    buildInputs = [ TestFatal TestRequires ];
     propagatedBuildInputs = [ ModuleImplementation ];
     meta = {
-      homepage = http://search.cpan.org/perldoc?CPAN::Meta::Spec;
+      homepage = https://metacpan.org/release/Params-Validate;
       description = "Validate method/function parameters";
+      maintainers = with maintainers; [ rycee ];
       license = stdenv.lib.licenses.artistic2;
     };
   };
@@ -7390,6 +7464,37 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  PathFindDev = buildPerlPackage {
+    name = "Path-FindDev-0.5.2";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/K/KE/KENTNL/Path-FindDev-0.5.2.tar.gz;
+      sha256 = "26e85cb063ecf5900dba30acaef260717b6c03b4926809d785917ef5b2a6fa63";
+    };
+    propagatedBuildInputs = [ ClassTiny PathIsDev PathTiny SubExporter ];
+    meta = {
+      homepage = https://github.com/kentnl/Path-FindDev;
+      description = "Find a development path somewhere in an upper hierarchy";
+      maintainers = with maintainers; [ rycee ];
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
+  PathIsDev = buildPerlPackage {
+    name = "Path-IsDev-1.001002";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/K/KE/KENTNL/Path-IsDev-1.001002.tar.gz;
+      sha256 = "95f98dd68cbda926eb0c2ed3061ac746a5f584af1bfe7206397f2e546960598d";
+    };
+    buildInputs = [ TestFatal ];
+    propagatedBuildInputs = [ ClassTiny FileHomeDir ModuleRuntime PathTiny RoleTiny SubExporter ];
+    meta = {
+      homepage = https://github.com/kentnl/Path-IsDev;
+      description = "Determine if a given Path resembles a development source tree";
+      maintainers = with maintainers; [ rycee ];
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   PathTiny = buildPerlPackage {
     name = "Path-Tiny-0.052";
     src = fetchurl {
@@ -7423,17 +7528,18 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
-  PerlCritic = buildPerlPackage {
-    name = "Perl-Critic-1.121";
+  PerlCritic = buildPerlModule {
+    name = "Perl-Critic-1.125";
     src = fetchurl {
-      url = mirror://cpan/authors/id/T/TH/THALJEF/Perl-Critic-1.121.tar.gz;
-      sha256 = "1y2bxjwzlp6ix51h36a5g3dqpaviaajij1rn22hpvcqxh4hh6car";
+      url = mirror://cpan/authors/id/T/TH/THALJEF/Perl-Critic-1.125.tar.gz;
+      sha256 = "503b718356b14d4c00ed486b66a0f622f4bef2b206be406ee7922c8270463fa1";
     };
     buildInputs = [ TestDeep ];
-    propagatedBuildInputs = [ BKeywords ConfigTiny EmailAddress ExceptionClass IOString ListMoreUtils PPI PPIxRegexp PPIxUtilities PerlTidy PodSpell Readonly StringFormat TaskWeaken ];
+    propagatedBuildInputs = [ BKeywords ConfigTiny EmailAddress ExceptionClass FileHomeDir FileWhich IOString ListMoreUtils ModulePluggable PPI PPIxRegexp PPIxUtilities PerlTidy PodSpell Readonly StringFormat TaskWeaken ];
     meta = {
       homepage = http://perlcritic.com;
       description = "Critique Perl source code for best-practices";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -7446,16 +7552,18 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
-  PerlIOutf8_strict = buildPerlModule {
-    name = "PerlIO-utf8_strict-0.005";
+  PerlIOutf8_strict = buildPerlPackage {
+    name = "PerlIO-utf8_strict-0.006";
     src = fetchurl {
-      url = mirror://cpan/authors/id/L/LE/LEONT/PerlIO-utf8_strict-0.005.tar.gz;
-      sha256 = "8956064ac2bf1f79bac868a9db93a44aade77df4d3e8b07ce31a40f987ef2e0e";
+      url = mirror://cpan/authors/id/L/LE/LEONT/PerlIO-utf8_strict-0.006.tar.gz;
+      sha256 = "980010e624c43be0a2aac8e1fe5db3fe43035940def75ca70401bb1ca98bd562";
     };
     buildInputs = [ TestException ];
     meta = {
+      homepage = https://metacpan.org/release/PerlIO-utf8_strict;
       description = "Fast and correct UTF-8 IO";
-      license = "perl";
+      maintainers = with maintainers; [ rycee ];
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
 
@@ -7619,29 +7727,33 @@ let self = _self // overrides; _self = with self; {
   };
 
   PPI = buildPerlPackage {
-    name = "PPI-1.215";
+    name = "PPI-1.220";
     src = fetchurl {
-      url = mirror://cpan/authors/id/A/AD/ADAMK/PPI-1.215.tar.gz;
-      sha256 = "db238e84da705b952b69f25554019ce70124079a0ad43713d0638aa14ba54878";
+      url = mirror://cpan/authors/id/M/MI/MITHALDU/PPI-1.220.tar.gz;
+      sha256 = "1e15be50e7d95a36d351af8bf5074f6695a2c72165e586d93e616183e7602b83";
     };
-    buildInputs = [ ClassInspector FileRemove TestNoWarnings TestObject TestSubCalls ];
+    buildInputs = [ CaptureTiny ClassInspector FileRemove IOAll TestNoWarnings TestObject TestSubCalls ];
     propagatedBuildInputs = [ Clone IOString ListMoreUtils ParamsUtil TaskWeaken ];
     meta = {
+      homepage = https://github.com/adamkennedy/PPI;
       description = "Parse, Analyze and Manipulate Perl (without perl)";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
-    doCheck = false;
+    # The 03_document works poorly with patchShebang.
+    preBuild = "rm -v t/03_document.t";
   };
 
   PPIxRegexp = buildPerlPackage {
-    name = "PPIx-Regexp-0.036";
+    name = "PPIx-Regexp-0.040";
     src = fetchurl {
-      url = mirror://cpan/authors/id/W/WY/WYANT/PPIx-Regexp-0.036.tar.gz;
-      sha256 = "1nnaxf1dmywacdgh8f1s2ki8jkrf2vi6bfhk70p1r9k1001idlfk";
+      url = mirror://cpan/authors/id/W/WY/WYANT/PPIx-Regexp-0.040.tar.gz;
+      sha256 = "e68a587739c6dd5ce56ba500af0274a34e461bed990842e49d95db4a79f149ae";
     };
     propagatedBuildInputs = [ ListMoreUtils PPI TaskWeaken ];
     meta = {
       description = "Parse regular expressions";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -7761,31 +7873,33 @@ let self = _self // overrides; _self = with self; {
   };
 
   PodElemental = buildPerlPackage {
-    name = "Pod-Elemental-0.103000";
+    name = "Pod-Elemental-0.103004";
     src = fetchurl {
-      url = mirror://cpan/authors/id/R/RJ/RJBS/Pod-Elemental-0.103000.tar.gz;
-      sha256 = "0ykf49n6ysm7ab5zwm8a009zzrzsnhxw94a9jvbq80yywzhnm847";
+      url = mirror://cpan/authors/id/R/RJ/RJBS/Pod-Elemental-0.103004.tar.gz;
+      sha256 = "43625cde7241fb174ad9c7eb45387fba410dc141d7de2323855eeab3590072c9";
     };
     buildInputs = [ TestDeep TestDifferences ];
-    propagatedBuildInputs = [ MixinLinewise Moose MooseAutobox MooseXTypes PodEventual StringRewritePrefix StringTruncate SubExporter SubExporterForMethods TestDeep TestDifferences namespaceautoclean ];
+    propagatedBuildInputs = [ ClassLoad MixinLinewise Moose MooseXTypes PodEventual StringRewritePrefix StringTruncate SubExporter SubExporterForMethods namespaceautoclean ];
     meta = {
-      homepage = https://github.com/rjbs/pod-elemental;
+      homepage = https://github.com/rjbs/Pod-Elemental;
       description = "Work with nestable Pod elements";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
 
   PodElementalPerlMunger = buildPerlPackage {
-    name = "Pod-Elemental-PerlMunger-0.093332";
+    name = "Pod-Elemental-PerlMunger-0.200002";
     src = fetchurl {
-      url = mirror://cpan/authors/id/R/RJ/RJBS/Pod-Elemental-PerlMunger-0.093332.tar.gz;
-      sha256 = "fc4c4ef76d2b557c590b998d08393b189a2af969d4d195439f37e7d7d466d062";
+      url = mirror://cpan/authors/id/R/RJ/RJBS/Pod-Elemental-PerlMunger-0.200002.tar.gz;
+      sha256 = "10d4adaaf293574907f1317e4b6cf992a520dee0bdcbd4d25137f96cbc80d3d4";
     };
     buildInputs = [ Moose PodElemental ];
-    propagatedBuildInputs = [ ListMoreUtils Moose PPI PodElemental namespaceautoclean ];
+    propagatedBuildInputs = [ ListAllUtils Moose PPI ParamsUtil PodElemental namespaceautoclean ];
     meta = {
-      homepage = https://github.com/rjbs/pod-elemental-perlmunger;
+      homepage = https://github.com/rjbs/Pod-Elemental-PerlMunger;
       description = "A thing that takes a string of Perl and rewrites its documentation";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -7799,14 +7913,17 @@ let self = _self // overrides; _self = with self; {
   };
 
   PodEventual = buildPerlPackage {
-    name = "Pod-Eventual-0.093330";
+    name = "Pod-Eventual-0.094001";
     src = fetchurl {
-      url = mirror://cpan/authors/id/R/RJ/RJBS/Pod-Eventual-0.093330.tar.gz;
-      sha256 = "29de14a69df8a26f7e8ff73daca5afa7acc84cc9b7ae28093a5b1af09a4830b6";
+      url = mirror://cpan/authors/id/R/RJ/RJBS/Pod-Eventual-0.094001.tar.gz;
+      sha256 = "be9fb8910b108e5d1a66f002b659ad22576e88d779b703dff9d15122c3f80834";
     };
-    propagatedBuildInputs = [ MixinLinewise TestDeep ];
+    buildInputs = [ TestDeep ];
+    propagatedBuildInputs = [ MixinLinewise ];
     meta = {
+      homepage = https://github.com/rjbs/Pod-Eventual;
       description = "Read a POD document as a series of trivial events";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -7848,25 +7965,34 @@ let self = _self // overrides; _self = with self; {
     propagatedBuildInputs = [constant PodEscapes];
   };
 
-  PodSpell = buildPerlPackage rec {
-    name = "Pod-Spell-1.01";
+  PodSpell = buildPerlPackage {
+    name = "Pod-Spell-1.17";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SB/SBURKE/${name}.tar.gz";
-      sha256 = "938648dca5b62e591783347f9d4d4e2a5239f9629c6adfed9a581b9457ef7d2e";
+      url = mirror://cpan/authors/id/X/XE/XENO/Pod-Spell-1.17.tar.gz;
+      sha256 = "2f6e0e58ea9f87c5cca7b355b7c23eb217105557d5589df5fcbc7bb3b5035b9d";
+    };
+    buildInputs = [ FileShareDirInstall TestDeep ];
+    propagatedBuildInputs = [ ClassTiny FileShareDirProjectDistDir LinguaENInflect ];
+    meta = {
+      homepage = https://metacpan.org/dist/Pod-Spell;
+      description = "A formatter for spellchecking Pod";
+      maintainers = with maintainers; [ rycee ];
+      license = stdenv.lib.licenses.artistic2;
     };
   };
 
   PodWeaver = buildPerlPackage {
-    name = "Pod-Weaver-4.004";
+    name = "Pod-Weaver-4.012";
     src = fetchurl {
-      url = mirror://cpan/authors/id/R/RJ/RJBS/Pod-Weaver-4.004.tar.gz;
-      sha256 = "0hw500qkbmnwm385za5x7ypijx0lqk8cfc9jq232v95ka0hqcg29";
+      url = mirror://cpan/authors/id/R/RJ/RJBS/Pod-Weaver-4.012.tar.gz;
+      sha256 = "d801cbfaff22d418943d0c5dcb8c145b8cc4d56741f9c33923ef891241116ad6";
     };
     buildInputs = [ PPI SoftwareLicense TestDifferences ];
-    propagatedBuildInputs = [ ConfigMVP ConfigMVPReaderINI DateTime ListMoreUtils LogDispatchouli Moose MooseAutobox ParamsUtil PodElemental StringFlogger StringFormatter StringRewritePrefix namespaceautoclean ];
+    propagatedBuildInputs = [ ConfigMVP ConfigMVPReaderINI DateTime ListMoreUtils LogDispatchouli MixinLinewise ModuleRuntime Moose ParamsUtil PodElemental StringFlogger StringFormatter StringRewritePrefix namespaceautoclean ];
     meta = {
-      homepage = https://github.com/rjbs/pod-weaver;
+      homepage = https://github.com/rjbs/Pod-Weaver;
       description = "Weave together a Pod document from an outline";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -7879,13 +8005,17 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
-  Readonly = buildPerlPackage rec {
-    name = "Readonly-1.03";
+  Readonly = buildPerlModule rec {
+    name = "Readonly-2.00";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RO/ROODE/${name}.tar.gz";
-      sha256 = "1shkyxajh6l87nif47ygnfxjwvqf3d3kjpdvxaff4957vqanii2k";
+      url = mirror://cpan/authors/id/S/SA/SANKO/Readonly-2.00.tar.gz;
+      sha256 = "9bd0156e958842fdfd6c3bb27a23b47232d4737a407d81fabc4dc64b9363bf98";
     };
     meta = {
+      homepage = https://github.com/sanko/readonly;
+      description = "Facility for creating read-only scalars, arrays, hashes";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
       platforms = stdenv.lib.platforms.linux;
     };
   };
@@ -8155,15 +8285,17 @@ let self = _self // overrides; _self = with self; {
   };
 
   SoftwareLicense = buildPerlPackage {
-    name = "Software-License-0.103005";
+    name = "Software-License-0.103010";
     src = fetchurl {
-      url = mirror://cpan/authors/id/R/RJ/RJBS/Software-License-0.103005.tar.gz;
-      sha256 = "050a14e0b3fb15763fd267fdd8ccc7ec8c459d8cc830b0bdc39ce09f5910f88c";
+      url = mirror://cpan/authors/id/R/RJ/RJBS/Software-License-0.103010.tar.gz;
+      sha256 = "929fbace96f69a0977a0380000820c93fc1af4e973a422c73e6cd254405fa47c";
     };
+    buildInputs = [ TryTiny ];
     propagatedBuildInputs = [ DataSection SubInstall TextTemplate ];
     meta = {
-      homepage = https://github.com/rjbs/software-license;
+      homepage = https://github.com/rjbs/Software-License;
       description = "Packages that provide templated software licenses";
+      maintainers = with maintainers; [ rycee ];
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
@@ -9512,6 +9644,22 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  TestRoo = buildPerlPackage {
+    name = "Test-Roo-1.004";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/D/DA/DAGOLDEN/Test-Roo-1.004.tar.gz;
+      sha256 = "21129a3cecb507b00948e16cf15fcde5dc4db235aba84afd7f47d22013a9ded6";
+    };
+    buildInputs = [ CaptureTiny ];
+    propagatedBuildInputs = [ Moo MooXTypesMooseLike SubInstall strictures ];
+    meta = {
+      homepage = https://github.com/dagolden/Test-Roo;
+      description = "Composable, reusable tests with roles and Moo";
+      license = stdenv.lib.licenses.asl20;
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   TestRequires = buildPerlPackage {
     name = "Test-Requires-0.06";
     src = fetchurl {
@@ -9796,6 +9944,19 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  TextBrew = buildPerlPackage {
+    name = "Text-Brew-0.02";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/K/KC/KCIVEY/Text-Brew-0.02.tar.gz;
+      sha256 = "aa1b85841cf9fc6fe338366bbc870a4e9304a27641e63f92a1fd96bee8ebf64c";
+    };
+    meta = {
+      description = "An implementation of the Brew edit distance";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = with maintainers; [ rycee ];
+    };
+  };
+
   TextCSV = buildPerlPackage rec {
     name = "Text-CSV-1.32";
     src = fetchurl {
