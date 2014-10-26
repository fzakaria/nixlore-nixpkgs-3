From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/71] fix gem builder
Date: Sun, 26 Oct 2014 20:11:30 +0000
Message-ID: <4677.patch.e1c40a679c33@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/e1c40a679c3398499dccd3696f7e3965cc872a1d
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gem.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index 5b2a2b9c2de0..6e83b4e611bc 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -78,30 +78,30 @@ ruby.stdenv.mkDerivation (attrs // {
     #       separate buildPhase.
     #       --ignore-dependencies is necessary as rubygems otherwise always
     #       connects to the repository, thus breaking pure builds.
-    GEM_HOME=$out \
+    GEM_HOME=$out/${ruby.gemPath} \
       gem install \
       --local \
       --force \
       --http-proxy "http://nodtd.invalid" \
       --ignore-dependencies \
       --build-root "/" \
-      --bindir "$out/bin" \
       --backtrace \
       $gempkg $gemFlags -- $buildFlags
 
-    rm -frv $out/cache # don't keep the .gem file here
+    rm -frv $out/${ruby.gemPath}/cache # don't keep the .gem file here
 
-    for prog in $out/bin/*; do
-      wrapProgram "$prog" \
-        --prefix GEM_PATH : "$out:$GEM_PATH" \
+    mkdir -p $out/bin
+    for prog in $out/${ruby.gemPath}/gems/*/bin/*; do
+      makeWrapper $prog $out/bin/$(basename $prog) \
+        --prefix GEM_PATH : "$out/${ruby.gemPath}:$GEM_PATH" \
         --prefix RUBYLIB : "${rubygems}/lib" \
         --set RUBYOPT rubygems \
         $extraWrapperFlags ''${extraWrapperFlagsArray[@]}
     done
 
     # looks like useless files which break build repeatability and consume space
-    rm -fv $out/doc/*/*/created.rid || true
-    rm -fv $out/gems/*/ext/*/mkmf.log || true
+    rm -fv $out/${ruby.gemPath}/doc/*/*/created.rid || true
+    rm -fv $out/${ruby.gemPath}/gems/*/ext/*/mkmf.log || true
 
     mkdir -p $out/nix-support
 
