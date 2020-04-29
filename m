From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mkDerivation mesonFlags: Fix arm cpu families
Date: Wed, 29 Apr 2020 03:00:10 +0000
Message-ID: <86283.patch.05d26adb0ad9@nixpkgs.nixlore.dev>
In-Reply-To: <86283@nixpkgs.nixlore.dev>
References: <86283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86283/commits/05d26adb0ad90ec17ad38a0ed638e9be33cbc7c7
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my haste to unbreak eval, I screwed up and got the bit-widths,
backwards.
---
 pkgs/stdenv/generic/make-derivation.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index b06541a7e413..09879451d8e4 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -257,8 +257,8 @@ in rec {
           mesonFlags = if mesonFlags == null then null else let
             # See https://mesonbuild.com/Reference-tables.html#cpu-families
             cpuFamily = platform: with platform;
-              /**/ if isAarch64 then "arm"
-              else if isAarch32 then "aarch64"
+              /**/ if isAarch32 then "arm"
+              else if isAarch64 then "aarch64"
               else if isx86_32  then "x86"
               else if isx86_64  then "x86_64"
               else platform.parsed.cpu.family + builtins.toString platform.parsed.cpu.bits;
