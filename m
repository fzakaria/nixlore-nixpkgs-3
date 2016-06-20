From: "William Casarin" <bill@casarin.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wkhtmltopdf: fix openssl bug (#15443)
Date: Mon, 20 Jun 2016 21:16:15 +0000
Message-ID: <16373.patch.0472af9f722f@nixpkgs.nixlore.dev>
In-Reply-To: <16373@nixpkgs.nixlore.dev>
References: <16373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16373/commits/0472af9f722f1dba8a620fe61ed28de2c14a3041
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cac460f6c4c95b7fa678373e6b4088c48f0b2a91)
---
 pkgs/tools/graphics/wkhtmltopdf/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/graphics/wkhtmltopdf/default.nix b/pkgs/tools/graphics/wkhtmltopdf/default.nix
index bcb7803785b0..8e0217ca839c 100644
--- a/pkgs/tools/graphics/wkhtmltopdf/default.nix
+++ b/pkgs/tools/graphics/wkhtmltopdf/default.nix
@@ -95,7 +95,6 @@ stdenv.mkDerivation rec {
         -no-xshape
         -no-xsync
         -opensource
-        -openssl
         -release
         -static
         -system-libjpeg
