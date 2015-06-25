From: "Calvin Cheng" <linchuan.cheng@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Set the preConfigure for stack
Date: Thu, 25 Jun 2015 06:54:25 +0000
Message-ID: <8497.patch.8e90cf576f56@nixpkgs.nixlore.dev>
In-Reply-To: <8497@nixpkgs.nixlore.dev>
References: <8497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8497/commits/8e90cf576f5619a7e53ff73b70dfd17b75e4daa8
X-GitHub-Login: calvinchengx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ++-
 pkgs/development/haskell-modules/hackage-packages.nix     | 1 -
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 269c020c3760..b60fd88b6dc6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -328,6 +328,7 @@ self: super: {
   riak = dontCheck super.riak;                          # http://hydra.cryp.to/build/498763/log/raw
   scotty-binding-play = dontCheck super.scotty-binding-play;
   slack-api = dontCheck super.slack-api;                # https://github.com/mpickering/slack-api/issues/5
+  stack = overrideCabal super.stack (drv: { preConfigure = "export HOME=$TMPDIR"; });
   stackage = dontCheck super.stackage;                  # http://hydra.cryp.to/build/501867/nixlog/1/raw
   textocat-api = dontCheck super.textocat-api;          # http://hydra.cryp.to/build/887011/log/raw
   warp = dontCheck super.warp;                          # http://hydra.cryp.to/build/501073/nixlog/5/raw
@@ -702,7 +703,7 @@ self: super: {
     enableSharedExecutables = false;
     postInstall = ''            # install man pages
       mv man $out/
-      find $out/man -type f ! -name "*.[0-9]" -exec rm {} +
+      find $out/man -type f ! -name "*.[0-9]" -exec rm {}
     '';
   });
 
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 3facbb847fe6..a9f389805fe3 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -118227,7 +118227,6 @@ self: {
          monad-logger path process resourcet temporary text transformers
          unix-compat
        ];
-       preConfigure = "export HOME=$TEMPDIR";
        homepage = "https://github.com/commercialhaskell/stack";
        description = "The Haskell Tool Stack";
        license = stdenv.lib.licenses.bsd3;
