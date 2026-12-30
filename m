From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] neovim: fix wrapper check passing on startup errors
Date: Wed, 30 Dec 2026 04:21:14 +0000
Message-ID: <609270.patch.8a8f2bcc5137@nixpkgs.nixlore.dev>
In-Reply-To: <609270@nixpkgs.nixlore.dev>
References: <609270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609270/commits/8a8f2bcc5137bce041e345cb8f8d41bca6b85253
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58cebcf7a720e3101430bf0ee66304b7446d3838)
---
 pkgs/applications/editors/neovim/wrapper.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 71b7066367de..daed80148d32 100644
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
 
