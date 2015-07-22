From: "Lancelot SIX" <lancelot@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torbrowser: 2.4.2 -> 2.4.3
Date: Wed, 22 Jul 2015 20:38:56 +0000
Message-ID: <8953.patch.d5bb9545f096@nixpkgs.nixlore.dev>
In-Reply-To: <8953@nixpkgs.nixlore.dev>
References: <8953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8953/commits/d5bb9545f096f9eb0195108fed4e0751c8dfbd45
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tor/torbrowser.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/tor/torbrowser.nix b/pkgs/tools/security/tor/torbrowser.nix
index 34803f03cd1e..aa85793be181 100644
--- a/pkgs/tools/security/tor/torbrowser.nix
+++ b/pkgs/tools/security/tor/torbrowser.nix
@@ -20,13 +20,13 @@ let
 
 in stdenv.mkDerivation rec {
   name = "tor-browser-${version}";
-  version = "4.5.2";
+  version = "4.5.3";
 
   src = fetchurl {
     url = "https://archive.torproject.org/tor-package-archive/torbrowser/${version}/tor-browser-linux${bits}-${version}_en-US.tar.xz";
     sha256 = if bits == "64" then
-      "139c85096ee85a65222753fbbee7c04e8cc494021f9afaf5c1a0f520dd7869b9" else
-      "960277aea38a3958f3ac573535302e61b3b0137169e5d7b9687cee648a5d5bec";
+      "24c517d2aeb15ba5eeda1eb87f483ed4fb0c22b07a95ca26af9f692e0d4d9b7c" else
+      "154d659583048e91870c40921561f0519babf6d3c9ac439f6fb74ed66824463f";
   };
 
   patchPhase = ''
