From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cbc: fix eval
Date: Thu, 21 Mar 2019 07:53:28 +0000
Message-ID: <58016.patch.a96eef709eb6@nixpkgs.nixlore.dev>
In-Reply-To: <58016@nixpkgs.nixlore.dev>
References: <58016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58016/commits/a96eef709eb69196e633c90cc74bf0143013573f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/cbc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/cbc/default.nix b/pkgs/applications/science/math/cbc/default.nix
index 59c08f96fecb..a95e50a973b5 100644
--- a/pkgs/applications/science/math/cbc/default.nix
+++ b/pkgs/applications/science/math/cbc/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, zlib, bzip2 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "cbc";
   version = "2.10.2";
 
