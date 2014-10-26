From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/71] ruby: allow for overriding the src
Date: Sun, 26 Oct 2014 20:11:47 +0000
Message-ID: <4677.patch.9ad38ec3229e@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677/commits/9ad38ec3229e2b29cf54213fb7d4b8d109d3898d
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/ruby/load-ruby-env.nix         | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/load-ruby-env.nix b/pkgs/development/interpreters/ruby/load-ruby-env.nix
index 913e2cb39f2c..c4356ed5f50f 100644
--- a/pkgs/development/interpreters/ruby/load-ruby-env.nix
+++ b/pkgs/development/interpreters/ruby/load-ruby-env.nix
@@ -43,16 +43,19 @@ let
 
   instantiate = (attrs:
     let
+      defaultAttrs = {
+        name = "${attrs.name}-${attrs.version}";
+        inherit ruby gemPath;
+      };
       gemPath = map (name: gemset''."${name}") (attrs.dependencies or []);
       fixedAttrs = attrs // (fixes."${attrs.name}" or (const {})) attrs;
+      withSource = fixedAttrs //
+        (if (lib.isDerivation fixedAttrs.src || builtins.isString fixedAttrs.src)
+           then {}
+           else { src = (fetchers."${fixedAttrs.src.type}" fixedAttrs); });
+
     in
-      buildRubyGem (
-        fixedAttrs // {
-          name = "${attrs.name}-${attrs.version}";
-          src = fetchers."${attrs.src.type}" attrs;
-          inherit ruby gemPath;
-        }
-      )
+      buildRubyGem (withSource // defaultAttrs)
   );
 
   gemset' = if builtins.isAttrs gemset then gemset else import gemset;
