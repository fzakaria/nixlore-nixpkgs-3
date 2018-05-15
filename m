From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stdenv cross adapter: Don't define crossConfig
Date: Tue, 15 May 2018 00:21:57 +0000
Message-ID: <40529.patch.5a860c20f303@nixpkgs.nixlore.dev>
In-Reply-To: <40529@nixpkgs.nixlore.dev>
References: <40529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40529/commits/5a860c20f3030df890084d00d7d487ded735326e
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All its uses have been removed.
---
 pkgs/stdenv/adapters.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 734119491a0b..18a9c7f38098 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -87,8 +87,6 @@ rec {
                  (hostPlatform.isAarch64 || hostPlatform.isMips || hostPlatform.libc == "musl")
                  pkgs.updateAutotoolsGnuConfigScriptsHook
             ;
-
-          crossConfig = hostPlatform.config;
         } // args.crossAttrs or {});
   };
 
