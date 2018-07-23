From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/44] libffi: don't check on darwin
Date: Mon, 23 Jul 2018 12:37:00 +0000
Message-ID: <44009.patch.dc9018dfa29a@nixpkgs.nixlore.dev>
In-Reply-To: <44009@nixpkgs.nixlore.dev>
References: <44009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44009/commits/dc9018dfa29a7df50e4ad51c60db5bf2e5cd980b
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libffi usages in stdenv broken darwin. We need to disable doCheck for that case.
---
 pkgs/development/libraries/libffi/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
index c35448066eea..6f1aeefa6758 100644
--- a/pkgs/development/libraries/libffi/default.nix
+++ b/pkgs/development/libraries/libffi/default.nix
@@ -1,6 +1,9 @@
 { stdenv, fetchurl, fetchpatch
 , buildPlatform, hostPlatform, autoreconfHook
-, doCheck ? true, dejagnu
+
+# libffi is used in darwin stdenv
+# we cannot run checks within it
+, doCheck ? !stdenv.isDarwin, dejagnu
 }:
 
 stdenv.mkDerivation rec {
