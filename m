From: "Joel Taylor" <me@joelt.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] add libs to GEM_PATH
Date: Fri, 08 Aug 2014 03:25:49 +0000
Message-ID: <3491.patch.0090d43271de@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491/commits/0090d43271de4c5a7ea49088a55da2681571cda6
X-GitHub-Login: pikajude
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
 
