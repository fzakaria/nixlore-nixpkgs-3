From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/71] ruby: cache gem files
Date: Sun, 26 Oct 2014 20:11:45 +0000
Message-ID: <4677.patch.aaa2e9705ab1@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/aaa2e9705ab1bcfebc14f598ae60237749e75033
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gem.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index 084d0fdb4662..ec263d568b82 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -113,6 +113,14 @@ stdenv.mkDerivation (attrs // {
     fi
     EOF
 
+    # Copy the gem file to the cache.
+    # This is very important in order for many parts of Bundler to not blow up.
+    # See https://github.com/bundler/bundler/issues/3327
+    gemname=$(basename $out/${ruby.gemPath}/gems/*).gem
+    echo "caching $gemname"
+    mkdir $out/${ruby.gemPath}/cache
+    cp $gempkg $out/${ruby.gemPath}/cache/$gemname
+
     runHook postInstall
   '';
 
