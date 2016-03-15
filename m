From: "Doug Beardsley" <mightybyte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghcjs: on Darwin, build unix-compat with libiconv
Date: Tue, 15 Mar 2016 04:24:43 +0000
Message-ID: <13931.patch.a0ecf9cee2f3@nixpkgs.nixlore.dev>
In-Reply-To: <13931@nixpkgs.nixlore.dev>
References: <13931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13931/commits/a0ecf9cee2f36bbbbe3da58a95236a342b91832b
X-GitHub-Login: mightybyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghcjs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
index 5c14fe788f7a..ad482f1824b1 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs.nix
@@ -24,6 +24,7 @@ self: super:
 
   network = addBuildTools super.network (pkgs.lib.optional pkgs.stdenv.isDarwin pkgs.darwin.libiconv);
   zlib = addBuildTools super.zlib (pkgs.lib.optional pkgs.stdenv.isDarwin pkgs.darwin.libiconv);
+  unix-compat = addBuildTools super.unix-compat (pkgs.lib.optional pkgs.stdenv.isDarwin pkgs.darwin.libiconv);
 
   # LLVM is not supported on this GHC; use the latest one.
   inherit (pkgs) llvmPackages;
