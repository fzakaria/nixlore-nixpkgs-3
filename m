From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-modules: fix conduit runtime dependency
Date: Wed, 16 Mar 2016 07:42:55 +0000
Message-ID: <13954.patch.b14a6f1f9822@nixpkgs.nixlore.dev>
In-Reply-To: <13954@nixpkgs.nixlore.dev>
References: <13954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13954/commits/b14a6f1f982265aa5a4ea0748c0cb9d8ba04a6cf
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
index 81c060a4c3ec..f2254cdd14a1 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
@@ -136,6 +136,7 @@ self: super: {
 
   # Needs void on pre 7.10.x compilers.
   conduit = addBuildDepend super.conduit self.void;
+  conduit_1_2_5 = addBuildDepend super.conduit_1_2_5 self.void;
 
   # Needs nats on pre 7.10.x compilers.
   semigroups = addBuildDepend super.semigroups self.nats;
