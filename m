From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nanomsg: 1.1.5 -> 1.3.0 (#566790)
Date: Mon, 14 Dec 2026 06:13:49 +0000
Message-ID: <602205.patch.792745b60737@nixpkgs.nixlore.dev>
In-Reply-To: <602205@nixpkgs.nixlore.dev>
References: <602205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602205/commits/792745b6073768207e149cf986b03874173b6ee7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit f737a47edcb0f183267af63012a545b3cd8ec654)
---
 pkgs/by-name/na/nanomsg/package.nix | 26 +++-----------------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/na/nanomsg/package.nix b/pkgs/by-name/na/nanomsg/package.nix
index 19a9eb0ee3ad..7b756f847b33 100644
--- a/pkgs/by-name/na/nanomsg/package.nix
+++ b/pkgs/by-name/na/nanomsg/package.nix
@@ -3,41 +3,21 @@
   stdenv,
   cmake,
   fetchFromGitHub,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.1.5";
+  version = "1.3.0";
   pname = "nanomsg";
 
   src = fetchFromGitHub {
     owner = "nanomsg";
     repo = "nanomsg";
-    rev = finalAttrs.version;
-    sha256 = "01ddfzjlkf2dgijrmm3j3j8irccsnbgfvjcnwslsfaxnrmrq5s64";
+    tag = finalAttrs.version;
+    hash = "sha256-AypUUWPC/LZhOZfkDHkMVsu7gLLIWGBOk3uqxMp6qUM=";
   };
 
-  patches = [
-    # Add pkgconfig fix from https://github.com/nanomsg/nanomsg/pull/1085
-    (fetchpatch {
-      url = "https://github.com/nanomsg/nanomsg/commit/e3323f19579529d272cb1d55bd6b653c4f34c064.patch";
-      hash = "sha256-URz7TAqqpKxqjgvQqNX4WNSShwiEzAvO2h0hCZ2NhVY=";
-    })
-    # Fix compatibility with Cmake 4.0 and up
-    (fetchpatch {
-      url = "https://github.com/nanomsg/nanomsg/commit/eb24489839de3e2419360c67cc38842f223836d9.patch";
-      hash = "sha256-yaQWWZLW4YbiI41oV0nj7zap3lEs0Gwwb9kTD6o3La8=";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
 
-  # https://github.com/nanomsg/nanomsg/issues/1082
-  postPatch = ''
-    substituteInPlace src/pkgconfig.in \
-      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
-  '';
-
   meta = {
     description = "Socket library that provides several common communication patterns";
     homepage = "https://nanomsg.org/";
