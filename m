From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/71] more gem improvements
Date: Sun, 26 Oct 2014 20:10:57 +0000
Message-ID: <4677.patch.321ee119a838@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/321ee119a8387d17e65dd83b69f60214d795faaf
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gem.nix     | 2 +-
 pkgs/development/interpreters/ruby/patches.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index 3e5057ef1d07..bb0bc2e48630 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -54,7 +54,7 @@ in ruby.stdenv.mkDerivation (attrs // {
 
     for prog in $out/bin/*; do
       wrapProgram "$prog" \
-        --prefix GEM_PATH : "$out/${ruby.gemPath}" \
+        --prefix GEM_PATH : "$out/${ruby.gemPath}:$GEM_PATH" \
         --prefix RUBYLIB : "${rubygems}/lib" \
         --set RUBYOPT rubygems \
         $extraWrapperFlags ''${extraWrapperFlagsArray[@]}
diff --git a/pkgs/development/interpreters/ruby/patches.nix b/pkgs/development/interpreters/ruby/patches.nix
index 3a0a330e6d42..cff21c900f57 100644
--- a/pkgs/development/interpreters/ruby/patches.nix
+++ b/pkgs/development/interpreters/ruby/patches.nix
@@ -43,7 +43,7 @@ in
 
     postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
       cat >> $out/nix-support/setup-hook <<EOF
-        addToSearchPath DYLD_INSERT_LIBRARIES "${v8}/lib/libv8.dylib"
+        export DYLD_INSERT_LIBRARIES="$DYLD_INSERT_LIBRARIES''${!DYLD_INSERT_LIBRARIES:+:}${v8}/lib/libv8.dylib"
       EOF
     '';
 
