From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:54:51 +0000
Message-ID: <8881.patch.3aa305d2aff8@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/3aa305d2aff870f69da126cbd0a01217ba212d91
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ccnx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ccnx/default.nix b/pkgs/development/libraries/ccnx/default.nix
index 01812b7baa91..981acbede20d 100644
--- a/pkgs/development/libraries/ccnx/default.nix
+++ b/pkgs/development/libraries/ccnx/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
     mkdir -p $out/include
     mkdir -p $out/lib
     mkdir -p $out/bin
-    substituteInPlace csrc/configure --replace "/usr/local" $out --replace "/usr/bin/env sh" "/bin/sh"
+    substituteInPlace csrc/configure --replace "/usr/local" $out --replace "/usr/bin/env sh" "${stdenv.shell}"
   '';
   meta = with stdenv.lib; {
     homepage = "http://www.ccnx.org/";
