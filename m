From: =?utf-8?q?Ga=C3=ABl_Donval?= <gdonval+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add `enableSigbusFix` attribute to `libsigsegv-2.11`
Date: Thu, 24 Aug 2017 15:01:01 +0000
Message-ID: <28536.patch.18e0699b9001@nixpkgs.nixlore.dev>
In-Reply-To: <28536@nixpkgs.nixlore.dev>
References: <28536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28536/commits/18e0699b9001f9801a7eefc2ab79757db262e762
X-GitHub-Login: gdonval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `enableSigbusFix` is `true`, applies the SIGBUS catch patch to `libsigsegv-2.11`.
---
 pkgs/development/libraries/libsigsegv/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libsigsegv/default.nix b/pkgs/development/libraries/libsigsegv/default.nix
index 961b3b2d883b..c4e4b54e9401 100644
--- a/pkgs/development/libraries/libsigsegv/default.nix
+++ b/pkgs/development/libraries/libsigsegv/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchurl
 , buildPlatform, hostPlatform
+, enableSigbusFix ? false # required by kernels < 3.18.6
 }:
 
 stdenv.mkDerivation rec {
@@ -11,6 +12,8 @@ stdenv.mkDerivation rec {
   };
 
   doCheck = hostPlatform == buildPlatform;
+  
+  patches = if enableSigbusFix then [ ./sigbus_fix.patch ] else [ ];
 
   meta = {
     homepage = http://www.gnu.org/software/libsigsegv/;
