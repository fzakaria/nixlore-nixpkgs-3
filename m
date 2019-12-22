From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hspell: split outputs
Date: Sun, 22 Dec 2019 08:59:51 +0000
Message-ID: <76166.patch.1870d097615b@nixpkgs.nixlore.dev>
In-Reply-To: <76166@nixpkgs.nixlore.dev>
References: <76166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76166/commits/1870d097615b3519eba4e8aa259dcfd41741c514
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hspell/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/hspell/default.nix b/pkgs/development/libraries/hspell/default.nix
index 32743e617970..c5f3f98c2cc0 100644
--- a/pkgs/development/libraries/hspell/default.nix
+++ b/pkgs/development/libraries/hspell/default.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation rec {
 
   PERL_USE_UNSAFE_INC = "1";
 
+  outputs = [ "bin" "out" "man" "dev" "lib" ];
+
   src = fetchurl {
     url = "${meta.homepage}${name}.tar.gz";
     sha256 = "08x7rigq5pa1pfpl30qp353hbdkpadr1zc49slpczhsn0sg36pd6";
