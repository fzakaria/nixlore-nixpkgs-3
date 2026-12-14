From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireguard-tools: fall back to coreutils on wg-quick
Date: Mon, 14 Dec 2026 23:24:57 +0000
Message-ID: <602557.patch.80204d8a450f@nixpkgs.nixlore.dev>
In-Reply-To: <602557@nixpkgs.nixlore.dev>
References: <602557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602557/commits/80204d8a450f115a0b5d19ef1341082025d2f3fe
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireguard-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wi/wireguard-tools/package.nix b/pkgs/by-name/wi/wireguard-tools/package.nix
index 025e1b9912b7..b2741c2e3512 100644
--- a/pkgs/by-name/wi/wireguard-tools/package.nix
+++ b/pkgs/by-name/wi/wireguard-tools/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchzip,
   nixosTests,
+  coreutils,
   iptables,
   iproute2,
   makeWrapper,
@@ -57,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
         } \
         --suffix PATH : ${
           lib.makeBinPath [
+            coreutils
             iptables
             openresolv
           ]
