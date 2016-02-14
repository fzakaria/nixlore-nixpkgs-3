From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bundix: cleaner substitution
Date: Sun, 14 Feb 2016 17:01:50 +0000
Message-ID: <12993.patch.9acbb9021b14@nixpkgs.nixlore.dev>
In-Reply-To: <12993@nixpkgs.nixlore.dev>
References: <12993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12993/commits/9acbb9021b1477a0a7f25d54d79811dc33b16e15
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the builtin substituteInPlace instead of sed
---
 .../interpreters/ruby/bundix/default.nix      | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/bundix/default.nix b/pkgs/development/interpreters/ruby/bundix/default.nix
index 245090e66e1a..1ce2528291eb 100644
--- a/pkgs/development/interpreters/ruby/bundix/default.nix
+++ b/pkgs/development/interpreters/ruby/bundix/default.nix
@@ -1,4 +1,4 @@
-{ buildRubyGem, lib, bundler, ruby, nix, nix-prefetch-scripts }:
+{ buildRubyGem, lib, bundler, ruby, nix, nix-prefetch-git }:
 
 buildRubyGem rec {
   inherit ruby;
@@ -12,19 +12,19 @@ buildRubyGem rec {
   buildInputs = [bundler];
 
   postInstall = ''
-    gem_root=$GEM_HOME/gems/${gemName}-${version}
-    sed \
-      -e 's|NIX_INSTANTIATE =.*|NIX_INSTANTIATE = "${nix}/bin/nix-instantiate"|' \
-      -i $gem_root/lib/bundix.rb
-    sed \
-      -e 's|NIX_HASH =.*|NIX_HASH = "${nix}/bin/nix-hash"|' \
-      -i $gem_root/lib/bundix.rb
-    sed \
-      -e 's|NIX_PREFETCH_URL =.*|NIX_PREFETCH_URL = "${nix}/bin/nix-prefetch-url"|' \
-      -i $gem_root/lib/bundix.rb
-    sed \
-      -e 's|NIX_PREFETCH_GIT =.*|NIX_PREFETCH_GIT = "${nix-prefetch-scripts}/bin/nix-prefetch-git"|' \
-      -i $gem_root/lib/bundix.rb
+    substituteInPlace $GEM_HOME/gems/${gemName}-${version}/lib/bundix.rb \
+      --replace \
+        "'nix-instantiate'" \
+        "'${nix}/bin/nix-instantiate'" \
+      --replace \
+        "'nix-hash'" \
+        "'${nix}/bin/nix-hash'" \
+      --replace \
+        "'nix-prefetch-url'" \
+        "'${nix}/bin/nix-prefetch-url'" \
+      --replace \
+        "'nix-prefetch-git'" \
+        "'${nix-prefetch-git}/bin/nix-prefetch-git'"
   '';
 
   meta = {
