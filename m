From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/71] silence rm failures
Date: Sun, 26 Oct 2014 20:11:14 +0000
Message-ID: <4677.patch.3e499b7b657c@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/3e499b7b657c6063bdaa7f77bd706acefcdc0a36
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/gem.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/gem.nix b/pkgs/development/interpreters/ruby/gem.nix
index ed898b65400e..dcef9ab592f6 100644
--- a/pkgs/development/interpreters/ruby/gem.nix
+++ b/pkgs/development/interpreters/ruby/gem.nix
@@ -70,8 +70,8 @@ in ruby.stdenv.mkDerivation (attrs // {
     done
 
     # looks like useless files which break build repeatability and consume space
-    rm $out/${ruby.gemPath}/doc/*/*/created.rid || true
-    rm $out/${ruby.gemPath}/gems/*/ext/*/mkmf.log || true
+    rm -f $out/${ruby.gemPath}/doc/*/*/created.rid || true
+    rm -f $out/${ruby.gemPath}/gems/*/ext/*/mkmf.log || true
 
     mkdir -p $out/nix-support
 
