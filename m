From: "Paolo Barbolini" <paolo.barbolini@m4ss.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxy: 3.5.1 -> 3.5.2
Date: Wed, 23 Dec 2026 23:25:10 +0000
Message-ID: <606695.patch.259acbf7968a@nixpkgs.nixlore.dev>
In-Reply-To: <606695@nixpkgs.nixlore.dev>
References: <606695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606695/commits/259acbf7968a89f03302ca890017793cbf7bf8a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.haproxy.org/download/3.5/src/CHANGELOG

(cherry picked from commit e55014fa075a0e8551aeafcd2d8f14fe14966a5b)
---
 pkgs/by-name/ha/haproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
index fe7a195c1c44..9fde403c0d1c 100644
--- a/pkgs/by-name/ha/haproxy/package.nix
+++ b/pkgs/by-name/ha/haproxy/package.nix
@@ -39,11 +39,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "haproxy";
-  version = "3.5.1";
+  version = "3.5.2";
 
   src = fetchurl {
     url = "https://www.haproxy.org/download/${lib.versions.majorMinor finalAttrs.version}/src/haproxy-${finalAttrs.version}.tar.gz";
-    hash = "sha256-o5E9gC42Tf5r59TM6ktSlgFntacGCTOiYrkEs5JC7J8=";
+    hash = "sha256-wgqfmXhPOcoPGY3wIg24TOa+LIC+19TNF8VAHImSueo=";
   };
 
   buildInputs = [
