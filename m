From: "Hugo Sales" <hugo+nixpkgs@hsal.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildEnv: look up `pathsToLink` in a hash
Date: Tue, 15 Dec 2026 17:22:45 +0000
Message-ID: <602867.patch.38cf38bbee99@nixpkgs.nixlore.dev>
In-Reply-To: <602867@nixpkgs.nixlore.dev>
References: <602867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602867/commits/38cf38bbee990b65986abbe665634c3c97aef418
X-GitHub-Login: someonewithpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/buildenv/builder.pl | 29 ++++++++++++++------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
index d065ec214e06..eec010c72326 100644
--- a/pkgs/build-support/buildenv/builder.pl
+++ b/pkgs/build-support/buildenv/builder.pl
@@ -42,27 +42,30 @@ if ($ENV{"NIX_ATTRS_JSON_FILE"} // "") {
     die "missing required environment variable NIX_ATTRS_JSON_FILE";
 }
 
+# Every element of pathsToLink, and every prefix of one that ends before a "/"
+my %pathsToLink = map { $_ => 1 } @pathsToLink;
+my %pathsToLinkPrefixes;
+for my $elem (@pathsToLink) {
+    for (my $i = 0; $i >= 0; $i = index($elem, "/", $i + 1)) {
+        $pathsToLinkPrefixes{substr($elem, 0, $i)} = 1;
+    }
+    $pathsToLinkPrefixes{$elem} = 1;
+}
+
 sub isInPathsToLink($path) {
+    return 1 if exists $pathsToLink{"/"};
     $path = "/" if $path eq "";
-    foreach my $elem (@pathsToLink) {
-        return 1 if
-            $elem eq "/" ||
-            (substr($path, 0, length($elem)) eq $elem
-             && (($path eq $elem) || (substr($path, length($elem), 1) eq "/")));
+    for (my $i = 0; $i >= 0; $i = index($path, "/", $i + 1)) {
+        return 1 if exists $pathsToLink{substr($path, 0, $i)};
     }
-    return 0;
+    return exists $pathsToLink{$path} ? 1 : 0;
 }
 
 # Returns whether a path in one of the linked packages may contain
 # files in one of the elements of pathsToLink.
 sub hasPathsToLink($path) {
-    foreach my $elem (@pathsToLink) {
-        return 1 if
-            $path eq "" ||
-            (substr($elem, 0, length($path)) eq $path
-             && (($path eq $elem) || (substr($elem, length($path), 1) eq "/")));
-    }
-    return 0;
+    return 1 if $path eq "" && @pathsToLink;
+    return exists $pathsToLinkPrefixes{$path} ? 1 : 0;
 }
 
 # Similar to `lib.isStorePath`
