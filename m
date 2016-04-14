From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sipsak: build with gcc 4.8
Date: Thu, 14 Apr 2016 18:53:24 +0000
Message-ID: <14699.patch.a3152d31df76@nixpkgs.nixlore.dev>
In-Reply-To: <14699@nixpkgs.nixlore.dev>
References: <14699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14699/commits/a3152d31df767c2dd8ee55ffb985e1dfd60c0273
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sipsak/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/sipsak/default.nix b/pkgs/tools/networking/sipsak/default.nix
index 7242417bf2be..614cfd36fb17 100644
--- a/pkgs/tools/networking/sipsak/default.nix
+++ b/pkgs/tools/networking/sipsak/default.nix
@@ -1,10 +1,11 @@
-{ stdenv, fetchurl, autoreconfHook, c-ares, openssl ? null }:
+{ stdenv, fetchurl, gcc48, autoreconfHook, c-ares, openssl ? null }:
 
 stdenv.mkDerivation rec {
   name = "sipsak-${version}";
   version = "4.1.2.1";
 
   buildInputs = [
+    gcc48
     autoreconfHook
     openssl
     c-ares
