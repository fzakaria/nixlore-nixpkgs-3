From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucl: patch shebang configure so full-featured 'bash' is used, fix
Date: Sun, 04 Feb 2018 16:37:53 +0000
Message-ID: <34592.patch.d8392af4b06e@nixpkgs.nixlore.dev>
In-Reply-To: <34592@nixpkgs.nixlore.dev>
References: <34592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34592/commits/d8392af4b06e931a4388700018932d8d3352a72f
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails to build when /bin/sh in sandbox is busybox-based,
didn't investigate why but this seems to fix it.
---
 pkgs/development/libraries/ucl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/ucl/default.nix b/pkgs/development/libraries/ucl/default.nix
index aa983b1394b1..38044fe38962 100644
--- a/pkgs/development/libraries/ucl/default.nix
+++ b/pkgs/development/libraries/ucl/default.nix
@@ -10,6 +10,10 @@ stdenv.mkDerivation {
   # needed to successfully compile with gcc 6
   NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.cc.isGNU "-std=c90";
 
+  preConfigure = ''
+    patchShebangs configure
+  '';
+
   meta = {
     homepage = http://www.oberhumer.com/opensource/ucl/;
     description = "Portable lossless data compression library";
