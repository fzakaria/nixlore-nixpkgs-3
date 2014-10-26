From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/71] add libs to GEM_PATH
Date: Sun, 26 Oct 2014 20:10:51 +0000
Message-ID: <4677.patch.3026d8833daf@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/3026d8833daf8bfe7d5c0f7cea2453ebb8fc8dbb
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gem.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index d8173de2ecc6..c7256954a151 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -82,6 +82,12 @@ in ruby.stdenv.mkDerivation (attrs // {
     rm $out/${ruby.gemPath}/doc/*/*/created.rid || true
     rm $out/${ruby.gemPath}/gems/*/ext/*/mkmf.log || true
 
+    mkdir -p $out/nix-support
+
+    cat > $out/nix-support/setup-hook <<EOF
+    addToSearchPath GEM_PATH $out/${ruby.gemPath}
+    EOF
+
     runHook postInstall
   '';
 
