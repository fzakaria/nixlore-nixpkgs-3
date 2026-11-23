From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] neovim: fix wrapper check passing on startup errors
Date: Mon, 23 Nov 2026 02:24:32 +0000
Message-ID: <591944.patch.58cebcf7a720@nixpkgs.nixlore.dev>
In-Reply-To: <591944@nixpkgs.nixlore.dev>
References: <591944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591944/commits/58cebcf7a720e3101430bf0ee66304b7446d3838
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/wrapper.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 9c66c701a6f3..d332e95278ec 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -278,6 +278,8 @@ let
             (lib.makeBinPath finalAttrs.runtimeDeps)
           ];
 
+        initLua = writeText "init.lua" finalAttrs.luaRcContent;
+
         providerLuaRc =
           let
             hostPython3 =
@@ -324,7 +326,7 @@ let
         ++ lib.optionals finalAttrs.wrapRc [
           "--set-default"
           "VIMINIT"
-          "lua dofile('${writeText "init.lua" finalAttrs.luaRcContent}')"
+          "lua dofile('${initLua}')"
         ]
         ++ finalAttrs.generatedWrapperArgs;
 
@@ -453,7 +455,8 @@ let
         checkPhase = ''
           runHook preCheck
 
-          $out/bin/nvim -i NONE -e +quitall!
+          # -es exits non-zero on errors, but only loads the config passed with -u
+          $out/bin/nvim -i NONE -es -V1 ${lib.optionalString finalAttrs.wrapRc "-u ${initLua}"} +quitall!
           runHook postCheck
         '';
 
