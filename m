From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/38] haskell-configuration-ghc-8.2.x: drop obsolete overrides
Date: Tue, 19 Dec 2017 16:29:22 +0000
Message-ID: <32854.patch.9e99aab45cef@nixpkgs.nixlore.dev>
In-Reply-To: <32854@nixpkgs.nixlore.dev>
References: <32854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32854/commits/9e99aab45cef8972de4e2876dcd217c609b83ffb
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-8.2.x.nix            | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
index c44edf6b02a3..1522e42d6e66 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
@@ -71,11 +71,4 @@ self: super: {
   # https://github.com/aristidb/aws/issues/238
   aws = doJailbreak super.aws;
 
-  # LTS-9 versions do not compile.
-  path = dontCheck super.path;
-  path-io = super.path-io_1_3_3;
-  trifecta = super.trifecta_1_7_1_1;
-  aeson-compat = dontCheck super.aeson-compat_0_3_7_1;  # test suite needs QuickCheck 2.10.*
-  binary-orphans = dontCheck super.binary-orphans_0_1_8_0; # test suite needs QuickCheck 2.10.*
-
 }
