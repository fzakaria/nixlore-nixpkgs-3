From: "Etienne Laurin" <etienne@atnnn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add Debian 9 Stretch
Date: Sat, 21 Jan 2017 01:13:59 +0000
Message-ID: <22009.patch.853dc1549412@nixpkgs.nixlore.dev>
In-Reply-To: <22009@nixpkgs.nixlore.dev>
References: <22009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22009/commits/853dc1549412deda745545aa5fc1a3adbd6e5f07
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/deb/deb-closure.pl | 20 ++++++++++++++------
 pkgs/build-support/vm/default.nix        | 22 ++++++++++++++++++++++
 2 files changed, 36 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/vm/deb/deb-closure.pl b/pkgs/build-support/vm/deb/deb-closure.pl
index bed397d6f07e..ea77383ff6fa 100644
--- a/pkgs/build-support/vm/deb/deb-closure.pl
+++ b/pkgs/build-support/vm/deb/deb-closure.pl
@@ -9,6 +9,7 @@ my @toplevelPkgs = @ARGV;
 
 
 my %packages;
+my %provides;
 
 
 # Parse the Packages file.
@@ -36,8 +37,19 @@ sub getDeps {
         }
         return @res;
     } elsif ($deps->isa('Dpkg::Deps::OR')) {
-        # Arbitrarily pick the first alternative.
-        return getDeps(($deps->get_deps())[0]);
+        # Arbitrarily pick the first viable alternative
+      alternative:
+        foreach my $try ($deps->get_deps()) {
+            my @tryNames = getDeps($try);
+            foreach my $dep (@tryNames) {
+                if (!defined $packages{$dep} && !defined $provides{$dep}) {
+                    print STDERR "Warning: unknown optional package $dep, skipping alternative\n";
+                    next alternative;
+                }
+            }
+            return @tryNames;
+        }
+        die "no viable alternatives found";
     } elsif ($deps->isa('Dpkg::Deps::Simple')) {
         return ($deps->{package});
     } else {
@@ -48,8 +60,6 @@ sub getDeps {
 
 # Process the "Provides" and "Replaces" fields to be able to resolve
 # virtual dependencies.
-my %provides;
-
 foreach my $cdata (values %packages) {
     if (defined $cdata->{Provides}) {
         my @provides = getDeps(Dpkg::Deps::deps_parse($cdata->{Provides}));
@@ -82,8 +92,6 @@ sub closePackage {
     my $cdata = $packages{$pkgName};
 
     if (!defined $cdata) {
-        die "unknown (virtual) package $pkgName"
-            unless defined $provides{$pkgName};
         print STDERR "virtual $pkgName: using $provides{$pkgName}\n";
         $pkgName = $provides{$pkgName};
         $cdata = $packages{$pkgName};
diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 64f4a759e1be..b4fd4eef816b 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1978,6 +1978,28 @@ rec {
       urlPrefix = mirror://debian;
       packages = commonDebianPackages;
     };
+
+    debian9x86_64 = {
+      name = "debian-9pre-stretch-amd64";
+      fullName = "Debian Stretch (amd64)";
+      packagesList = fetchurl {
+        url = mirror://debian/dists/stretch/main/binary-amd64/Packages.xz;
+        sha256 = "1ihfcrrjz2nwh5wxa8b90m24b5z7q5p1h2ydfg9f1b6pdk81f6ji";
+      };
+      urlPrefix = mirror://debian;
+      packages = commonDebianPackages;
+    };
+
+    debian9i386 = {
+      name = "debian-9pre-stretch-i386";
+      fullName = "Debian Stretch (i386)";
+      packagesList = fetchurl {
+        url = mirror://debian/dists/stretch/main/binary-i386/Packages.xz;
+        sha256 = "08gikw2pfm76fdl14b6sjx07dwp70ycgdj3zir296b7xrwiymima";
+      };
+      urlPrefix = mirror://debian;
+      packages = commonDebianPackages;
+    };
   };
 
 
