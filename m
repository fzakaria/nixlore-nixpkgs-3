From: "Dmitriy Volkov" <wldhx@wldhx.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.req: Disable tests
Date: Sat, 30 Sep 2017 11:56:43 +0000
Message-ID: <29950.patch.dcbe2af54020@nixpkgs.nixlore.dev>
In-Reply-To: <29950@nixpkgs.nixlore.dev>
References: <29950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29950/commits/dcbe2af540201df37a170af0ba497df4724eef5f
X-GitHub-Login: wldhx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://github.com/mrkkrp/req/issues/14
---
 pkgs/development/haskell-modules/hackage-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 7509196d4a9a..ad588d503218 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -164808,6 +164808,7 @@ self: {
          data-default-class hspec hspec-core http-client http-types
          monad-control mtl QuickCheck retry text time unordered-containers
        ];
+       doCheck = false; # https://github.com/mrkkrp/req/issues/14
        homepage = "https://github.com/mrkkrp/req";
        description = "Easy-to-use, type-safe, expandable, high-level HTTP library";
        license = stdenv.lib.licenses.bsd3;
