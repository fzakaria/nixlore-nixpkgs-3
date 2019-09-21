From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] vale: use buildGoPackage
Date: Sat, 21 Sep 2019 21:02:16 +0000
Message-ID: <69229.patch.d3116ca29d80@nixpkgs.nixlore.dev>
In-Reply-To: <69229@nixpkgs.nixlore.dev>
References: <69229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69229/commits/d3116ca29d80c0eaf8ef6cf0dabc603881b2fb11
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/vale/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/vale/default.nix b/pkgs/tools/text/vale/default.nix
index b73015dd19f3..308f893e73b7 100644
--- a/pkgs/tools/text/vale/default.nix
+++ b/pkgs/tools/text/vale/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, buildGoModule, fetchFromGitHub }:
+{ stdenv, buildGoPackage, fetchFromGitHub }:
 
-buildGoModule rec {
+buildGoPackage rec {
   pname = "vale";
   version = "1.7.1";
 
@@ -13,7 +13,7 @@ buildGoModule rec {
     sha256 = "1qi3brjppiymk6as0xic2n3bhq8g8qw1z8d9a24w60x9gp52yq5m";
   };
 
-  modSha256 = "0av728w22rrlw2030d09q5dz9ks58p3n4g1hx4xcs0gi33sdsdb8";
+  goPackagePath = "github.com/errata-ai/vale";
 
   meta = with stdenv.lib; {
     homepage = https://errata-ai.github.io/vale/;
