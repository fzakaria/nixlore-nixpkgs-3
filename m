From: "Hugo Sales" <hugo+nixpkgs@hsal.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildEnv: check for single-file outputs only at the top level
Date: Tue, 15 Dec 2026 17:22:46 +0000
Message-ID: <602867.patch.802cf173d3d5@nixpkgs.nixlore.dev>
In-Reply-To: <602867@nixpkgs.nixlore.dev>
References: <602867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602867/commits/802cf173d3d566e19c5f57d8598cdfd0bf0d728e
X-GitHub-Login: someonewithpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`findFiles` used `-f`, which `stat()`s the files, but only the package
itself could be a store path, so we can test that first
---
 pkgs/build-support/buildenv/builder.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
index eec010c72326..b44845b92b91 100644
--- a/pkgs/build-support/buildenv/builder.pl
+++ b/pkgs/build-support/buildenv/builder.pl
@@ -135,7 +135,7 @@ sub prependDangling($path) {
 
 sub findFiles($relName, $target, $baseName, $ignoreCollisions, $checkCollisionContents, $priority, $ignoreSingleFileOutputs) {
     # The store path must not be a file when not ignoreSingleFileOutputs
-    if (-f $target && isStorePath $target) {
+    if ($relName eq "" && -f $target && isStorePath $target) {
         if ($ignoreSingleFileOutputs) {
             warn "The store path $target is a file and can't be merged into an environment using pkgs.buildEnv, ignoring it";
             return;
