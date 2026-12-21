From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] cpuminer: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:21:06 +0000
Message-ID: <605490.patch.26ba108104fb@nixpkgs.nixlore.dev>
In-Reply-To: <605490@nixpkgs.nixlore.dev>
References: <605490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605490/commits/26ba108104fbce9bdb2b1a29139a7f5caab40ea6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/cp/cpuminer/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cpuminer/package.nix b/pkgs/by-name/cp/cpuminer/package.nix
index f8fc77cddc58..ba88b60ddad7 100644
--- a/pkgs/by-name/cp/cpuminer/package.nix
+++ b/pkgs/by-name/cp/cpuminer/package.nix
@@ -30,13 +30,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = if stdenv.cc.isClang then "${perl}/bin/perl ./nomacro.pl" else null;
 
-  nativeBuildInputs = [ autoreconfHook ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    curl # libcurl.m4
+  ];
   buildInputs = [
     curl
     jansson
   ];
 
-  configureFlags = [ "CFLAGS=-O3" ];
+  configureFlags = [
+    "CFLAGS=-O3"
+    "--with-libcurl=${lib.getDev curl}"
+  ];
 
   meta = {
     homepage = "https://github.com/pooler/cpuminer";
