From: "Gleb Peregud" <gleber.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] Simplify patch and move pc compile call into buildPhase
Date: Sat, 12 Dec 2015 13:16:17 +0000
Message-ID: <11651.patch.eac25eaf69b8@nixpkgs.nixlore.dev>
In-Reply-To: <11651@nixpkgs.nixlore.dev>
References: <11651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11651/commits/eac25eaf69b8df9da28b1f94cb009320671ce32a
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/erlang-modules/build-hex.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/erlang-modules/build-hex.nix b/pkgs/development/erlang-modules/build-hex.nix
index d5c71f882ff9..f6b873f433a2 100644
--- a/pkgs/development/erlang-modules/build-hex.nix
+++ b/pkgs/development/erlang-modules/build-hex.nix
@@ -22,11 +22,7 @@ stdenv.mkDerivation (attrs // {
 
     # TODO: figure out how to provide 'pc' plugin hermetically
     ${if compilePorts then ''
-    echo "{plugins, [pc]}.
-    {provider_hooks,
-    [{post,
-     [{compile, {pc, compile}},
-      {clean, {pc, clean}}]}]}." >> rebar.config
+    echo "{plugins, [pc]}." >> rebar.config
     '' else ''''}
 
     ${postPatch}
@@ -58,8 +54,8 @@ stdenv.mkDerivation (attrs // {
   # this hermetic
   buildPhase = ''
     runHook preBuild
-    HOME=. rebar3 update
-    HOME=. rebar3 compile
+    HOME=. rebar3 do update, compile
+    HOME=. rebar3 pc compile
     runHook postBuild
   '';
 
