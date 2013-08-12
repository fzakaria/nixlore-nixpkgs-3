From: "Alexander Foremny" <alexanderforemny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable tests in Elm
Date: Mon, 12 Aug 2013 09:56:52 +0000
Message-ID: <824.patch.08de84699d38@nixpkgs.nixlore.dev>
In-Reply-To: <824@nixpkgs.nixlore.dev>
References: <824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/824/commits/08de84699d38d7074901f181904710d56a4f0959
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elm does not serve any tests besides a test that always fails.
---
 pkgs/development/compilers/elm/elm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/elm/elm.nix b/pkgs/development/compilers/elm/elm.nix
index 95b4b1cd4eca..edc1541b5a90 100644
--- a/pkgs/development/compilers/elm/elm.nix
+++ b/pkgs/development/compilers/elm/elm.nix
@@ -3,6 +3,7 @@
 }:
 
 cabal.mkDerivation (self: {
+  doCheck = false;
   pname = "Elm";
   version = "0.9.0.1";
   sha256 = "0p6sqfrf11xpgj7y81hsjbvsyyyfvc4nzcg6gmfwyqkg3qc3yg6v";
