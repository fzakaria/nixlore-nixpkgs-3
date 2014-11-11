From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/57] haskell-highlighting-kate: make build work without patching
Date: Tue, 11 Nov 2014 13:00:03 +0000
Message-ID: <4943.patch.fffcb14e0636@nixpkgs.nixlore.dev>
In-Reply-To: <4943@nixpkgs.nixlore.dev>
References: <4943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4943/commits/fffcb14e0636ed2713066177005e788e8d82a1f8
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 201826b1e897..78cdf27dce9b 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -59947,7 +59947,7 @@ self: {
 
   "highlighting-kate" = callPackage
     ({ mkDerivation, base, blaze-html, containers, Diff, directory
-     , filepath, mtl, parsec, process, regex-pcre, utf8-string
+     , filepath, mtl, parsec, pcre-light, process, utf8-string
      }:
      mkDerivation {
        pname = "highlighting-kate";
@@ -59956,14 +59956,14 @@ self: {
        isLibrary = true;
        isExecutable = true;
        buildDepends = [
-         base blaze-html containers filepath mtl parsec regex-pcre
+         base blaze-html containers filepath mtl parsec pcre-light
          utf8-string
        ];
        testDepends = [
          base blaze-html containers Diff directory filepath process
        ];
+       configureFlags = [ "-fpcre-light" ];
        jailbreak = true;
-       prePatch = "sed -i -e 's|regex-pcre-builtin >= .*|regex-pcre|' highlighting-kate.cabal";
        homepage = "http://github.com/jgm/highlighting-kate";
        description = "Syntax highlighting";
        license = "GPL";
