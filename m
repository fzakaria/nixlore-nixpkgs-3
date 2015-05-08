From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-wreq: fix on GHC 7.10.1
Date: Fri, 08 May 2015 19:10:54 +0000
Message-ID: <7766.patch.4dd38267e123@nixpkgs.nixlore.dev>
In-Reply-To: <7766@nixpkgs.nixlore.dev>
References: <7766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7766/commits/4dd38267e123265b14a6c1d7b37cbe1bd5d3d905
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cherry picks the fix from upstream.
---
 pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
index 65281a758b8a..148e158c00a7 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
@@ -319,7 +319,9 @@ self: super: {
   vector_0_10_9_3 = markBroken super.vector_0_10_9_3;
 
   # https://github.com/bos/wreq/issues/61
-  wreq = markBrokenVersion "0.3.0.1" (dontCheck super.wreq);
+  wreq = appendPatch (dontCheck super.wreq)
+    (pkgs.fetchpatch { url = "https://github.com/bos/wreq/commit/28c3b40c1e0b50a3c2a341e57c1569dd627706b0.patch";
+                       sha256 = "187v8h80j6lnz5d6n9szm09gmwm6x46pw7krny86gsh2myl42k2s"; });
   wreq-sb = dontDistribute (dontCheck super.wreq-sb);
   hipbot = dontDistribute super.hipbot;
   bitcoin-api = dontDistribute super.bitcoin-api;
