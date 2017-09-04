From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proggyfonts: fix output hash
Date: Mon, 04 Sep 2017 04:14:39 +0000
Message-ID: <28960.patch.3dacd0c34ccf@nixpkgs.nixlore.dev>
In-Reply-To: <28960@nixpkgs.nixlore.dev>
References: <28960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28960/commits/3dacd0c34ccfc01f51dc246de868651b0dc2bfb8
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this derivation was broken by
c6e200ea7c8eb71463d239285236e2a429fd06cd

cc @volth

Fixes proggyfonts failure in #28643
---
 pkgs/data/fonts/proggyfonts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/proggyfonts/default.nix b/pkgs/data/fonts/proggyfonts/default.nix
index 9637a6c85b02..74b250ac30e4 100644
--- a/pkgs/data/fonts/proggyfonts/default.nix
+++ b/pkgs/data/fonts/proggyfonts/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
-  outputHash = "06jsf3rw6q4l1jrw1161h4vxa1xbvpry5x12d8sh5g7hjk88p77g";
+  outputHash = "19m6h9hvdb2p99yrh3pk8gagb8y4w6sd6k4k0ycxz6wj4q8ccggs";
 
   meta = with stdenv.lib; {
     homepage = http://upperbounds.net;
