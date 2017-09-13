From: "Brandon Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] whitespace (tab) and minor fixes in jetbrains update.pl
Date: Wed, 13 Sep 2017 13:39:15 +0000
Message-ID: <29312.patch.6ec14322174d@nixpkgs.nixlore.dev>
In-Reply-To: <29312@nixpkgs.nixlore.dev>
References: <29312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29312/commits/6ec14322174dc134ffe0c5216062e06ab736547c
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/update.pl | 39 ++++++++++---------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/update.pl b/pkgs/applications/editors/jetbrains/update.pl
index 8502f5430647..c010d7b0bfb9 100755
--- a/pkgs/applications/editors/jetbrains/update.pl
+++ b/pkgs/applications/editors/jetbrains/update.pl
@@ -54,26 +54,27 @@ sub update_nix_block {
       my ($version) = $block =~ /version\s*=\s*"([^"]+)"/;
       die "no version in $block" unless $version;
       if ($version eq $latest_versions{$channel}) {
-	print("$channel is up to date at $version\n");
-      } else {
-	print("updating $channel: $version -> $latest_versions{$channel}\n");
-	my ($url) = $block =~ /url\s*=\s*"([^"]+)"/;
-	# try to interpret some nix
-	my ($name) = $block =~ /name\s*=\s*"([^"]+)"/;
-	$name =~ s/\$\{version\}/$latest_versions{$channel}/;
-	$url =~ s/\$\{name\}/$name/;
-	$url =~ s/\$\{version\}/$latest_versions{$channel}/;
-	die "$url still has some interpolation" if $url =~ /\$/;
-	my ($sha256) = get("$url.sha256") =~ /^([0-9a-f]{64})/;
-	unless ( $sha256 ) {
-	    my $full_version = $latest_versions{"full1_" . $channel};
-	    my $last_version_try = $latest_versions{$channel};
-            $url =~ s/$last_version_try/$full_version/;
-	}
-	($sha256) = get("$url.sha256") =~ /^([0-9a-f]{64})/;
+        print("$channel is up to date at $version\n");
+      }
+      else {
+        print("updating $channel: $version -> $latest_versions{$channel}\n");
+        my ($url) = $block =~ /url\s*=\s*"([^"]+)"/;
+        # try to interpret some nix
+        my ($name) = $block =~ /name\s*=\s*"([^"]+)"/;
+        $name =~ s/\$\{version\}/$latest_versions{$channel}/;
+        $url =~ s/\$\{name\}/$name/;
+        $url =~ s/\$\{version\}/$latest_versions{$channel}/;
+        die "$url still has some interpolation" if $url =~ /\$/;
+        my ($sha256) = get("$url.sha256") =~ /^([0-9a-f]{64})/;
+        unless ( $sha256 ) {
+          my $full_version = $latest_versions{"full1_" . $channel};
+          my $last_version_try = $latest_versions{$channel};
+          $url =~ s/$last_version_try/$full_version/;
+	  ($sha256) = get("$url.sha256") =~ /^([0-9a-f]{64})/;
+        }
         die "invalid sha256 in $url.sha256" unless $sha256;
-	$block =~ s#version\s*=\s*"([^"]+)".+$#version = "$latest_versions{$channel}"; /* updated by script */#m;
-	$block =~ s#sha256\s*=\s*"([^"]+)".+$#sha256 = "$sha256"; /* updated by script */#m;
+        $block =~ s#version\s*=\s*"([^"]+)".+$#version = "$latest_versions{$channel}"; /* updated by script */#m;
+        $block =~ s#sha256\s*=\s*"([^"]+)".+$#sha256 = "$sha256"; /* updated by script */#m;
       }
     }
     else {
