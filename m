From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skylighting 0.1.1.5: disable check phase.
Date: Tue, 09 May 2017 20:40:26 +0000
Message-ID: <25657.patch.81a15ce04900@nixpkgs.nixlore.dev>
In-Reply-To: <25657@nixpkgs.nixlore.dev>
References: <25657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25657/commits/81a15ce04900eb51eb875ba1e7e396bbec3edb9f
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

   Perl:                                    FAIL
      Exception: RegexException "Error compiling regex /\\$(?=\\\\\\)/ at offset 9\nmissing )"

This is solved by
https://github.com/jgm/skylighting/commit/d5f03c8558989add6c696f30d7ccf5788486f1b1
(in release 0.3).
---
 pkgs/development/haskell-modules/configuration-nix.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index e2dc2dbe35e6..b49d23fc9128 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -161,6 +161,7 @@ self: super: builtins.intersectAttrs super {
   scotty-binding-play = dontCheck super.scotty-binding-play;
   servant-router = dontCheck super.servant-router;
   serversession-backend-redis = dontCheck super.serversession-backend-redis;
+  skylighting = dontCheck super.skylighting;            # https://github.com/jgm/skylighting/issues/8
   slack-api = dontCheck super.slack-api;                # https://github.com/mpickering/slack-api/issues/5
   socket = dontCheck super.socket;
   stackage = dontCheck super.stackage;                  # http://hydra.cryp.to/build/501867/nixlog/1/raw
