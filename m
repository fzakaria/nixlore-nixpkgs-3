From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] vimus: disable Linux 32 bit builds
Date: Sat, 10 Jan 2015 15:13:49 +0000
Message-ID: <5690.patch.1bfa102c9be1@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/1bfa102c9be1050a5d54f6e13f369ef5f7544f7a
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ghc.haskell.org/trac/ghc/ticket/9825
(cherry picked from commit 57c5b8f5e179a758d9e9eb7f856e5f5bdb2fc5a3)
---
 pkgs/applications/audio/vimus/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/vimus/default.nix b/pkgs/applications/audio/vimus/default.nix
index 6bd51760e884..7118f1876dcf 100644
--- a/pkgs/applications/audio/vimus/default.nix
+++ b/pkgs/applications/audio/vimus/default.nix
@@ -25,5 +25,6 @@ cabal.mkDerivation (self: {
     license = self.stdenv.lib.licenses.mit;
     platforms = self.ghc.meta.platforms;
     maintainers = with self.stdenv.lib.maintainers; [ jzellner ];
+    broken = self.stdenv.isLinux && self.stdenv.isi686;
   };
 })
