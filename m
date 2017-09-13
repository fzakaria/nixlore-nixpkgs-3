From: "Brandon Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixing url handling for alternative version names
Date: Wed, 13 Sep 2017 13:39:16 +0000
Message-ID: <29312.patch.0892235c85a7@nixpkgs.nixlore.dev>
In-Reply-To: <29312@nixpkgs.nixlore.dev>
References: <29312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29312/commits/0892235c85a74ca365115119e065c46fc1eecf52
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/default.nix | 6 +++---
 pkgs/applications/editors/jetbrains/update.pl   | 7 ++++---
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 17d53c50ae13..6434548ecb06 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -320,12 +320,12 @@ in
 
   phpstorm = buildPhpStorm rec {
     name = "phpstorm-${version}";
-    version = "2017.2.3"; /* updated by script */
+    version = "2017.2.4"; /* updated by script */
     description = "Professional IDE for Web and PHP developers";
     license = stdenv.lib.licenses.unfree;
     src = fetchurl {
       url = "https://download.jetbrains.com/webide/PhpStorm-${version}.tar.gz";
-      sha256 = "ee2fb52218a4d81d72d1fbab84ff9cc905695b6c2bafb5747daea8ee1487e782"; /* updated by script */
+      sha256 = "7ee7afac677dd62d67d70f9fbf2e634ccf06bd80d8750babd0e78b1679e9c342"; /* updated by script */
     };
     wmClass = "jetbrains-phpstorm";
     update-channel = "PS2017.2";
@@ -372,7 +372,7 @@ in
 
   rider = buildRider rec {
     name = "rider-${version}";
-    version = "171.4456.3271"; /* updated by script */
+    version = "2017.2-171.4456.3271"; /* updated by script */
     description = "A cross-platform .NET IDE based on the IntelliJ platform and ReSharper";
     license = stdenv.lib.licenses.unfree;
     src = fetchurl {
diff --git a/pkgs/applications/editors/jetbrains/update.pl b/pkgs/applications/editors/jetbrains/update.pl
index c010d7b0bfb9..433d26b3309e 100755
--- a/pkgs/applications/editors/jetbrains/update.pl
+++ b/pkgs/applications/editors/jetbrains/update.pl
@@ -66,14 +66,15 @@ sub update_nix_block {
         $url =~ s/\$\{version\}/$latest_versions{$channel}/;
         die "$url still has some interpolation" if $url =~ /\$/;
         my ($sha256) = get("$url.sha256") =~ /^([0-9a-f]{64})/;
+        my $version_string = $latest_versions{$channel};
         unless ( $sha256 ) {
           my $full_version = $latest_versions{"full1_" . $channel};
-          my $last_version_try = $latest_versions{$channel};
-          $url =~ s/$last_version_try/$full_version/;
+          $url =~ s/$version_string/$full_version/;
 	  ($sha256) = get("$url.sha256") =~ /^([0-9a-f]{64})/;
+	  $version_string = $full_version;
         }
         die "invalid sha256 in $url.sha256" unless $sha256;
-        $block =~ s#version\s*=\s*"([^"]+)".+$#version = "$latest_versions{$channel}"; /* updated by script */#m;
+        $block =~ s#version\s*=\s*"([^"]+)".+$#version = "$version_string"; /* updated by script */#m;
         $block =~ s#sha256\s*=\s*"([^"]+)".+$#sha256 = "$sha256"; /* updated by script */#m;
       }
     }
