From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/71] stop using gross dependency resolution
Date: Sun, 26 Oct 2014 20:10:52 +0000
Message-ID: <4677.patch.e9328fa7c37b@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/e9328fa7c37b0d00064b236d87637a1d6eeaf797
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gem.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index c7256954a151..e07ae1ac0f0c 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -61,14 +61,14 @@ in ruby.stdenv.mkDerivation (attrs // {
     '';
 
   installPhase = ''
-    GEM_PATH="${depsPath}" GEM_HOME=$out/${ruby.gemPath} \
+    GEM_HOME=$out/${ruby.gemPath} \
       gem install -p http://nodtd.invalid \
       --build-root / -n "$out/bin" "$src" $gemFlags -- $buildFlags
     rm -frv $out/${ruby.gemPath}/cache # don't keep the .gem file here
 
     for prog in $out/bin/*; do
       wrapProgram "$prog" \
-        --prefix GEM_PATH : "$out/${ruby.gemPath}:${depsPath}" \
+        --prefix GEM_PATH : "$out/${ruby.gemPath}" \
         --prefix RUBYLIB : "${rubygems}/lib" \
         --set RUBYOPT rubygems \
         $extraWrapperFlags ''${extraWrapperFlagsArray[@]}
