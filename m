From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.CPAN: fix build, patch url content was changed
Date: Mon, 02 Mar 2020 01:23:20 +0000
Message-ID: <81480.patch.558bc8a9df8c@nixpkgs.nixlore.dev>
In-Reply-To: <81480@nixpkgs.nixlore.dev>
References: <81480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81480/commits/558bc8a9df8c9aa9a68d4fe99caa8d4ded5fa4f2
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LoadBlessed patch in PR 80471 was included from a GitHub PR
without a commit reference, and the contents have changed.

Updated the patch from the merged PR, and stored as a file.
---
 ...YAML-modules-default-for-LoadBlessed.patch | 22 +++++++++++++++++++
 pkgs/top-level/perl-packages.nix              |  6 +----
 2 files changed, 23 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/perl-modules/perl-CPAN-YAML-modules-default-for-LoadBlessed.patch

diff --git a/pkgs/development/perl-modules/perl-CPAN-YAML-modules-default-for-LoadBlessed.patch b/pkgs/development/perl-modules/perl-CPAN-YAML-modules-default-for-LoadBlessed.patch
new file mode 100644
index 000000000000..70e40ab22540
--- /dev/null
+++ b/pkgs/development/perl-modules/perl-CPAN-YAML-modules-default-for-LoadBlessed.patch
@@ -0,0 +1,22 @@
+diff --git a/lib/CPAN.pm b/lib/CPAN.pm
+index 2d87f47f..2e28c9fc 100644
+--- a/lib/CPAN.pm
++++ b/lib/CPAN.pm
+@@ -558,7 +558,9 @@ sub _yaml_loadfile {
+         # 5.6.2 could not do the local() with the reference
+         # so we do it manually instead
+         my $old_loadcode = ${"$yaml_module\::LoadCode"};
++        my $old_loadblessed = ${"$yaml_module\::LoadBlessed"};
+         ${ "$yaml_module\::LoadCode" } = $CPAN::Config->{yaml_load_code} || 0;
++        ${ "$yaml_module\::LoadBlessed" } = 1;
+ 
+         my ($code, @yaml);
+         if ($code = UNIVERSAL::can($yaml_module, "LoadFile")) {
+@@ -582,6 +584,7 @@ sub _yaml_loadfile {
+             }
+         }
+         ${"$yaml_module\::LoadCode"} = $old_loadcode;
++        ${"$yaml_module\::LoadBlessed"} = $old_loadblessed;
+         return \@yaml;
+     } else {
+         # this shall not be done by the frontend
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 316be1531529..7912546b819a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3295,11 +3295,7 @@ let
       sha256 = "b4b1471a2881e2d616f59e723879b4110ae485b79d5962f115119c28cf69e07f";
     };
     patches = [
-      (fetchpatch {
-        url = "https://patch-diff.githubusercontent.com/raw/andk/cpanpm/pull/133.diff";
-        name = "patch-YAML-modules-default-for-LoadBlessed-was-changed-to-false";
-        sha256 = "0i8648cwshzzd0b34gyfn68s1vs85d8336ggk2kl99awah1ydsfr";
-      })
+      ../development/perl-modules/perl-CPAN-YAML-modules-default-for-LoadBlessed.patch
     ];
     propagatedBuildInputs = [ ArchiveZip CPANChecksums CPANPerlReleases Expect FileHomeDir LWP LogLog4perl ModuleBuild TermReadKey YAML YAMLLibYAML YAMLSyck ];
     meta = {
