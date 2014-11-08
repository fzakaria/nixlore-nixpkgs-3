From: "Levi Campbell" <levicc00123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Re-created memcache nix file to address comments made on my initial pull request.
Date: Sat, 08 Nov 2014 20:55:40 +0000
Message-ID: <4899.patch.1dd228e6ff98@nixpkgs.nixlore.dev>
In-Reply-To: <4899@nixpkgs.nixlore.dev>
References: <4899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4899/commits/1dd228e6ff9835e08fc4a17dd8c1d3c90034474a
X-GitHub-Login: levicc00123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/memcache/0.0.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/memcache/0.0.0.nix b/pkgs/development/libraries/haskell/memcache/0.0.0.nix
index 88fe5de047b1..64c3d10cd124 100644
--- a/pkgs/development/libraries/haskell/memcache/0.0.0.nix
+++ b/pkgs/development/libraries/haskell/memcache/0.0.0.nix
@@ -1,6 +1,6 @@
-{ haskellPackages ? (import <nixpkgs> {}).haskellPackages }:
+{ cabal, binary, blazeBuilder, network }:
 
-with haskellPackages; cabal.mkDerivation (self: {
+cabal.mkDerivation (self: {
   pname = "memcache";
   version = "0.0.0";
   sha256 = "0bwnr28wn5anc2bcg2fwci3rgn2ykxp1gg58qg97d7lw1djmikwr";
