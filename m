From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cb0cat: add 'unix' to platforms list
Date: Sun, 02 Mar 2014 12:19:20 +0000
Message-ID: <1867.patch.433257ad94e8@nixpkgs.nixlore.dev>
In-Reply-To: <1867@nixpkgs.nixlore.dev>
References: <1867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1867/commits/433257ad94e892ff3cf302c5d955889582392c9e
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/tools/security/cb0cat/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/cb0cat/default.nix b/pkgs/tools/security/cb0cat/default.nix
index e35434f3cc26..251c91260561 100644
--- a/pkgs/tools/security/cb0cat/default.nix
+++ b/pkgs/tools/security/cb0cat/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "cryptographic tool based on the CBEAMr0 sponge function";
     homepage    = "https://www.cblnk.com";
+    platforms   = stdenv.lib.platforms.unix;
     license     = stdenv.lib.licenses.bsd3;
     maintainers = [ stdenv.lib.maintainers.thoughtpolice ];
   };
