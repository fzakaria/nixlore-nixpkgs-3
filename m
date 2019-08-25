From: "Alkeryn" <plbraundev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckb-next: use qt5's mkDerivation
Date: Sun, 25 Aug 2019 00:14:53 +0000
Message-ID: <67417.patch.a977f7e15e34@nixpkgs.nixlore.dev>
In-Reply-To: <67417@nixpkgs.nixlore.dev>
References: <67417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67417/commits/a977f7e15e34b74e4f9c383eaf370f442cf48595
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ckb-next/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
index fdb0f008a6cb..b02446cd3e1b 100644
--- a/pkgs/tools/misc/ckb-next/default.nix
+++ b/pkgs/tools/misc/ckb-next/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, fetchFromGitHub, substituteAll, udev
+{ stdenv, mkDerivation, fetchFromGitHub, substituteAll, udev
 , pkgconfig, qtbase, cmake, zlib, kmod }:
 
-stdenv.mkDerivation rec {
+mkDerivation rec {
   version = "0.3.2";
   name = "ckb-next-${version}";
 
