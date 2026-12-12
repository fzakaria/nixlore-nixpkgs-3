From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] fdk_aac: backport i686 build fix
Date: Sat, 12 Dec 2026 15:19:34 +0000
Message-ID: <601400.patch.ee3439fc534b@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/ee3439fc534bec1bfcff39dc4e2cf56c43799557
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151934.SMiaxFMjehKcLRhHNfSiYTFK3py2JDm7vLAv4HZ6DwA@z>

---
 pkgs/by-name/fd/fdk_aac/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/fd/fdk_aac/package.nix b/pkgs/by-name/fd/fdk_aac/package.nix
index d0bd98946ed9..61dd5e815468 100644
--- a/pkgs/by-name/fd/fdk_aac/package.nix
+++ b/pkgs/by-name/fd/fdk_aac/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   exampleSupport ? false, # Example encoding program
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,6 +15,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cLlYV7lY+495RIkweoeEXd5MwfzqBg8/KfQOSy/hbII=";
   };
 
+  # backport i686 build fix
+  patches = lib.optionals stdenv.hostPlatform.isi686 [
+    (fetchpatch {
+      url = "https://github.com/mstorsjo/fdk-aac/commit/c41c3c7516ea8d0d78a53b96b30bed3a29745cc6.diff";
+      hash = "sha256-x5cVaXCiUjugHWZO5fZlX2frEuqIfLCuxB0ildlSub8=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
