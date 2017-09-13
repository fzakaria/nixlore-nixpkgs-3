From: "Brandon Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] handling new download url format (for e.g. Rider)
Date: Wed, 13 Sep 2017 13:39:14 +0000
Message-ID: <29312.patch.d2a9df1e6743@nixpkgs.nixlore.dev>
In-Reply-To: <29312@nixpkgs.nixlore.dev>
References: <29312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29312/commits/d2a9df1e67432625f57354ca7ed9e7d2ad166e09
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/default.nix             |  8 +++----
 pkgs/applications/editors/jetbrains/update.pl | 21 +++++++++++++------
 2 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 0a493f5c46ec..17d53c50ae13 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -372,15 +372,15 @@ in
 
   rider = buildRider rec {
     name = "rider-${version}";
-    version = "171.4456.1432"; /* updated by script */
+    version = "171.4456.3271"; /* updated by script */
     description = "A cross-platform .NET IDE based on the IntelliJ platform and ReSharper";
     license = stdenv.lib.licenses.unfree;
     src = fetchurl {
-      url = "https://download.jetbrains.com/resharper/Rider-RC-${version}.tar.gz";
-      sha256 = "37bad69cdfcc4f297b2500a7bb673af7ef8f1fd45baa4eb2fa388d2c4bcb41ee"; /* updated by script */
+      url = "https://download.jetbrains.com/resharper/JetBrains.Rider-${version}.tar.gz";
+      sha256 = "2979efedd0ada257191d928aafa682af299c536ad0cc47fe764fb4038f493d5d"; /* updated by script */
     };
     wmClass = "jetbrains-rider";
-    update-channel = "rider_2017_1_eap";
+    update-channel = "rider_2017_2_eap";
   };
 
   ruby-mine = buildRubyMine rec {
diff --git a/pkgs/applications/editors/jetbrains/update.pl b/pkgs/applications/editors/jetbrains/update.pl
index d25c1c972393..8502f5430647 100755
--- a/pkgs/applications/editors/jetbrains/update.pl
+++ b/pkgs/applications/editors/jetbrains/update.pl
@@ -27,24 +27,29 @@ sub get_latest_versions {
     next unless $latest_build;
 
     # version as in download url
+    my ($version) = $latest_build =~ /^<build [^>]*version="([^"]+)"/;
+    my ($fullNumber) = $latest_build =~ /^<build [^>]*fullNumber="([^"]+)"/;
+    my $latest_version_full1 = "$version-$fullNumber";
+    $latest_version_full1 =~ s/\s*EAP//;
+
     my ($latest_version) = $latest_build =~ /^<build [^>]*version="([^"]+)"/;
     ($latest_version) = $latest_build =~ /^<build [^>]*fullNumber="([^"]+)"/ if $latest_version =~ / /;
 
     $h{$id} = $latest_version;
+    $h{"full1_" . $id} = $latest_version_full1;
   }
   return %h;
 }
 
 my %latest_versions = get_latest_versions();
-#for my $ch (sort keys %latest_versions) {
+# for my $ch (sort keys %latest_versions) {
 #  print("$ch $latest_versions{$ch}\n");
-#}
+# }
 
 sub update_nix_block {
   my ($block) = @_;
   my ($channel) = $block =~ /update-channel\s*=\s*"([^"]+)"/;
   if ($channel) {
-      print "channel is $channel\n";
     if ($latest_versions{$channel}) {
       my ($version) = $block =~ /version\s*=\s*"([^"]+)"/;
       die "no version in $block" unless $version;
@@ -59,10 +64,14 @@ sub update_nix_block {
 	$url =~ s/\$\{name\}/$name/;
 	$url =~ s/\$\{version\}/$latest_versions{$channel}/;
 	die "$url still has some interpolation" if $url =~ /\$/;
-
 	my ($sha256) = get("$url.sha256") =~ /^([0-9a-f]{64})/;
-	die "invalid sha256 in $url.sha256" unless $sha256;
-
+	unless ( $sha256 ) {
+	    my $full_version = $latest_versions{"full1_" . $channel};
+	    my $last_version_try = $latest_versions{$channel};
+            $url =~ s/$last_version_try/$full_version/;
+	}
+	($sha256) = get("$url.sha256") =~ /^([0-9a-f]{64})/;
+        die "invalid sha256 in $url.sha256" unless $sha256;
 	$block =~ s#version\s*=\s*"([^"]+)".+$#version = "$latest_versions{$channel}"; /* updated by script */#m;
 	$block =~ s#sha256\s*=\s*"([^"]+)".+$#sha256 = "$sha256"; /* updated by script */#m;
       }
