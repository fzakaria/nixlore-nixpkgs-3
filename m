From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/71] fixup gem install flags
Date: Sun, 26 Oct 2014 20:11:13 +0000
Message-ID: <4677.patch.6863853879c9@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/6863853879c9f8bb61ade5c0761cb7dc394f655f
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gem.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index dc6f7419a219..ed898b65400e 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -45,8 +45,16 @@ in ruby.stdenv.mkDerivation (attrs // {
   installPhase = ''
     runHook preInstall
     GEM_HOME=$out/${ruby.gemPath} \
-      gem install -p http://nodtd.invalid \
-      --build-root / -n "$out/bin" "$src" $gemFlags -- $buildFlags
+      gem install \
+      --local \
+      --force \
+      --http-proxy "http://nodtd.invalid" \
+      --ignore-dependencies \
+      --build-root "/" \
+      --bindir "$out/bin" \
+      --backtrace \
+      $src $gemFlags -- $buildFlags
+
     rm -frv $out/${ruby.gemPath}/cache # don't keep the .gem file here
 
     for prog in $out/bin/*; do
