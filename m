From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rnv: fix missing `rec`
Date: Sat, 25 Feb 2017 00:08:26 +0000
Message-ID: <23162.patch.f18a93178d4a@nixpkgs.nixlore.dev>
In-Reply-To: <23162@nixpkgs.nixlore.dev>
References: <23162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23162/commits/f18a93178d4ab77a9d0a6a3dfaeea513fb0a84cd
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/xml/rnv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/xml/rnv/default.nix b/pkgs/tools/text/xml/rnv/default.nix
index 97dbd6029686..fef8b9db2ffd 100644
--- a/pkgs/tools/text/xml/rnv/default.nix
+++ b/pkgs/tools/text/xml/rnv/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, expat }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   name = "rnv-${version}";
   version = "1.7.11";
 
