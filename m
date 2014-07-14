From: "Cody Goodman" <codygman.consulting@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dom-selector: Skip tests
Date: Mon, 14 Jul 2014 05:48:32 +0000
Message-ID: <3268.patch.d77572fb769f@nixpkgs.nixlore.dev>
In-Reply-To: <3268@nixpkgs.nixlore.dev>
References: <3268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3268/commits/d77572fb769f6ce47f3a93af213b835564f07c76
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also filed an issue with the package maintainer at nebuta/dom-selector#3
---
 pkgs/development/libraries/haskell/dom-selector/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/dom-selector/default.nix b/pkgs/development/libraries/haskell/dom-selector/default.nix
index c220e857d10a..789eb354b310 100644
--- a/pkgs/development/libraries/haskell/dom-selector/default.nix
+++ b/pkgs/development/libraries/haskell/dom-selector/default.nix
@@ -12,6 +12,7 @@ cabal.mkDerivation (self: {
   testDepends = [
     blazeHtml htmlConduit parsec QuickCheck text thLift xmlConduit
   ];
+  doCheck = false;
   meta = {
     homepage = "https://github.com/nebuta/";
     description = "DOM traversal by CSS selectors for xml-conduit package";
