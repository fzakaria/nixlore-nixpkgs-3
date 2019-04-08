From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add version field
Date: Mon, 08 Apr 2019 10:40:33 +0000
Message-ID: <59173.patch.a8cde1346877@nixpkgs.nixlore.dev>
In-Reply-To: <59173@nixpkgs.nixlore.dev>
References: <59173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59173/commits/a8cde13468772aa1a371287123127181d813f365
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/macdylibbundler/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/macdylibbundler/default.nix b/pkgs/development/tools/misc/macdylibbundler/default.nix
index 50ef1aee287f..ebe62452440e 100644
--- a/pkgs/development/tools/misc/macdylibbundler/default.nix
+++ b/pkgs/development/tools/misc/macdylibbundler/default.nix
@@ -1,7 +1,8 @@
 { stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  name = "macdylibbundler";
+  name = "macdylibbundler-${version}";
+  version = "20180825";
 
   src = fetchFromGitHub {
     owner = "auriamg";
