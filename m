From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] haskell: fix eval
Date: Fri, 13 Jul 2018 21:44:03 +0000
Message-ID: <43498.patch.63f23d6a1dba@nixpkgs.nixlore.dev>
In-Reply-To: <43498@nixpkgs.nixlore.dev>
References: <43498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43498/commits/63f23d6a1dbaa9287ba7c7322d71a0246391ea22
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 19823d5f7ff5..ac84d915a20e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1121,7 +1121,6 @@ self: super: {
   unliftio = addTestToolDepend super.unliftio self.hspec-discover;
   word8 = addTestToolDepend super.word8 self.hspec-discover;
   distributive = addTestToolDepend super.distributive self.hspec-discover;
-  facade = addTestToolDepend super.facade self.hspec-discover;
   logging-facade = addTestToolDepend super.logging-facade self.hspec-discover;
   interpolate = addTestToolDepend super.interpolate self.hspec-discover;
   http-types = addTestToolDepend super.http-types self.hspec-discover;
