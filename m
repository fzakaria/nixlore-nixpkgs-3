From: "Alexander Flatter" <flatter@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/71] importGems doesn't crash if gemOverrides not given
Date: Sun, 26 Oct 2014 20:11:17 +0000
Message-ID: <4677.patch.f4d5fa4da6a5@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/f4d5fa4da6a56e0bbfebb27f1a1603bd7b73b450
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/bundix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/bundix.nix b/pkgs/development/interpreters/ruby/bundix.nix
index b4cc4bbb31f5..f86190005bb2 100644
--- a/pkgs/development/interpreters/ruby/bundix.nix
+++ b/pkgs/development/interpreters/ruby/bundix.nix
@@ -6,7 +6,7 @@
       expr = callPackage path {};
       ruby = config.ruby;
       rubyLibs = rubyLibsWith ruby;
-      gems = rubyLibs.importGems expr.gemset config.gemOverrides;
+      gems = rubyLibs.importGems gemset (config.gemOverrides or (gemset: {}));
     in {
       inherit ruby; # TODO: Set ruby using expr.rubyVersion if not given.
       gemPath = map (drv: "${drv}/${ruby.gemPath}") (
