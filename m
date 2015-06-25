From: "Calvin Cheng" <linchuan.cheng@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] temporary directory for `$HOME` is required for stack to compile
Date: Thu, 25 Jun 2015 06:54:24 +0000
Message-ID: <8497.patch.a52bec600478@nixpkgs.nixlore.dev>
In-Reply-To: <8497@nixpkgs.nixlore.dev>
References: <8497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8497/commits/a52bec600478395ff200218c6e99b75591e5a3f3
X-GitHub-Login: calvinchengx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index a9f389805fe3..3facbb847fe6 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -118227,6 +118227,7 @@ self: {
          monad-logger path process resourcet temporary text transformers
          unix-compat
        ];
+       preConfigure = "export HOME=$TEMPDIR";
        homepage = "https://github.com/commercialhaskell/stack";
        description = "The Haskell Tool Stack";
        license = stdenv.lib.licenses.bsd3;
