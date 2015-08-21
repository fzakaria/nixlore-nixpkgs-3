From: "Tanner Doshier" <doshitan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elm: fix patch hashes
Date: Fri, 21 Aug 2015 03:14:54 +0000
Message-ID: <9381.patch.5adba5cf6fb6@nixpkgs.nixlore.dev>
In-Reply-To: <9381@nixpkgs.nixlore.dev>
References: <9381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9381/commits/5adba5cf6fb66b40c20f91bb5b0a30cc9d71af3c
X-GitHub-Login: doshitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 4a056e61de95..51e19614dddc 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -45,14 +45,14 @@ let
               buildTools = drv.buildTools or [] ++ [ self.elm-make ];
               patches = [ (fetchpatch {
                 url = "https://github.com/elm-lang/elm-reactor/commit/ca4d91d3fc7c6f72aa802d79fd1563ab5f3c4f2c.patch";
-                sha256 = "1msq7rvjid27m11lwcz9r1vyczlk7bfknyywqln300c8bgqyl45j";
+                sha256 = "0cjcv5rvrq7v1j8n8w87ljgza522cm32cy4n4rq5ysjq3qnaxwcq";
               }) ];
               preConfigure = makeElmStuff (import ./packages/elm-reactor-elm.nix);
             });
 
             elm-package = hlib.appendPatch elmPkgs'.elm-package (fetchpatch {
               url = "https://github.com/elm-lang/elm-package/commit/af517f2ffe15f8ec1d8c38f01ce188bbdefea47a.patch";
-              sha256 = "0yq5vawmp9qq5w6qfy12r32ahpvccra749pnhg0zdykrj369m8a8";
+              sha256 = "1l66i4qssp0mcq8yypcn1ps3n2bskyfiqf0qr8gan6wz3znafpy9";
             });
 
             elm-repl = hlib.overrideCabal elmPkgs'.elm-repl (drv: {
