From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.servant-auth-server: disable tests
Date: Wed, 08 Jan 2020 19:24:11 +0000
Message-ID: <77333.patch.911e0a115ff2@nixpkgs.nixlore.dev>
In-Reply-To: <77333@nixpkgs.nixlore.dev>
References: <77333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77333/commits/911e0a115ff2f36b349ba2637527f63e5fae325b
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests currently depend on an old version of warp and jailbreaking
results in failing tests.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7b06628dbc7e..0da165ecaea1 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -40,6 +40,9 @@ self: super: {
   # The test suite depends on old versions of tasty and QuickCheck.
   hackage-security = dontCheck super.hackage-security;
 
+  # The tests depend on an old version of warp.
+  servant-auth-server = dontCheck super.servant-auth-server;
+
   # enable using a local hoogle with extra packagages in the database
   # nix-shell -p "haskellPackages.hoogleLocal { packages = with haskellPackages; [ mtl lens ]; }"
   # $ hoogle server
