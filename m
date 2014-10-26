From: "Alexander Flatter" <flatter@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/71] Expose gems when using loadRubyEnv
Date: Sun, 26 Oct 2014 20:11:20 +0000
Message-ID: <4677.patch.5b928301c16f@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/5b928301c16fc515ac8149da1a6420ecc8fd221f
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/bundix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/bundix.nix b/pkgs/development/interpreters/ruby/bundix.nix
index f662517b2de9..691b4c5e9799 100644
--- a/pkgs/development/interpreters/ruby/bundix.nix
+++ b/pkgs/development/interpreters/ruby/bundix.nix
@@ -37,7 +37,7 @@ in
       rubyLibs = rubyLibsWith ruby;
       gems = rubyLibs.importGems gemset (config.gemOverrides or (gemset: {}));
     in {
-      inherit ruby; # TODO: Set ruby using expr.rubyVersion if not given.
+      inherit ruby gems; # TODO: Set ruby using expr.rubyVersion if not given.
       gemPath = map (drv: "${drv}") (
         builtins.filter (value: lib.isDerivation value) (lib.attrValues gems)
       );
