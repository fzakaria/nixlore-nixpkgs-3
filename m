From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbsigntool: backport upstream patch for openssl providers
Date: Mon, 14 Dec 2026 23:30:53 +0000
Message-ID: <602562.patch.39c42227277b@nixpkgs.nixlore.dev>
In-Reply-To: <602562@nixpkgs.nixlore.dev>
References: <602562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602562/commits/39c42227277b660a00d55a33a316f0cb603ecacd
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

engines are removed in openssl 4, so the apis to handle them don't exist
anymore. sbsigntool had some features which used them and thusly don't
work. to fix this, pick the patch [1] the from the `next` branch [2] in
order to use openssl 3+'s providers and build without engine support.
arch applies this same patch [3].

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/jejb/sbsigntools.git/commit/?id=53922bc1b084922a7434f634ca4a0715a12f65cc
[2]: https://git.kernel.org/pub/scm/linux/kernel/git/jejb/sbsigntools.git/log/?h=next
[3]: https://gitlab.archlinux.org/archlinux/packaging/packages/sbsigntools/-/blob/d09ec5363ebfc8ed43075440f944468d5ccd5772/PKGBUILD#L37
---
 pkgs/by-name/sb/sbsigntool/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sb/sbsigntool/package.nix b/pkgs/by-name/sb/sbsigntool/package.nix
index 03107b8a27bd..c53158b5e6fa 100644
--- a/pkgs/by-name/sb/sbsigntool/package.nix
+++ b/pkgs/by-name/sb/sbsigntool/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchgit,
+  fetchpatch,
   autoconf,
   automake,
   pkg-config,
@@ -27,7 +28,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5DInWgl1gThjjfGOsts1H1s1GbMCkd0gjbmG3gA3Fhg=";
   };
 
-  patches = [ ./autoconf.patch ];
+  patches = [
+    ./autoconf.patch
+    (fetchpatch {
+      name = "add-support-for-openssl3-providers-and-building-without-engines.patch";
+      url = "https://git.kernel.org/pub/scm/linux/kernel/git/jejb/sbsigntools.git/patch/?id=53922bc1b084922a7434f634ca4a0715a12f65cc";
+      hash = "sha256-RAd9V3PW1VOUF3AntG6u21tZiYRRMS4g02gNgI5PSoQ=";
+    })
+  ];
 
   prePatch = "patchShebangs .";
 
