From: =?utf-8?q?Ga=C3=ABl_Donval?= <gdonval+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add `enableSigbusFix` attribute to `libsigsegv-2.5`
Date: Thu, 24 Aug 2017 15:01:02 +0000
Message-ID: <28536.patch.633d44fcd276@nixpkgs.nixlore.dev>
In-Reply-To: <28536@nixpkgs.nixlore.dev>
References: <28536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28536/commits/633d44fcd276e37a91ce27bfbd3138489149e660
X-GitHub-Login: gdonval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `enableSigbusFix` is `true`, applies the SIGBUS catch patch to `libsigsegv-2.5`.
---
 pkgs/development/libraries/libsigsegv/2.5.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libsigsegv/2.5.nix b/pkgs/development/libraries/libsigsegv/2.5.nix
index 0712ba92f60a..c313d87c0de2 100644
--- a/pkgs/development/libraries/libsigsegv/2.5.nix
+++ b/pkgs/development/libraries/libsigsegv/2.5.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl
+, enableSigbusFix ? false # required by kernels < 3.18.6
+}:
 
 stdenv.mkDerivation rec {
   name = "libsigsegv-2.5";
@@ -7,6 +9,8 @@ stdenv.mkDerivation rec {
     url = "mirror://gnu/libsigsegv/${name}.tar.gz";
     sha256 = "0fvcsq9msi63vrbpvks6mqkrnls5cfy6bzww063sqhk2h49vsyyg";
   };
+  
+  patches = if enableSigbusFix then [ ./sigbus_fix.patch ] else [ ];
 
   meta = {
     homepage = http://libsigsegv.sf.net;
