From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] jhiccup: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:30:35 +0000
Message-ID: <605495.patch.2122c636217f@nixpkgs.nixlore.dev>
In-Reply-To: <605495@nixpkgs.nixlore.dev>
References: <605495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605495/commits/2122c636217f765c03a8c75632c251301b8301da
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/jh/jhiccup/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/jh/jhiccup/package.nix b/pkgs/by-name/jh/jhiccup/package.nix
index c0bf87a17d61..a2747e2ea942 100644
--- a/pkgs/by-name/jh/jhiccup/package.nix
+++ b/pkgs/by-name/jh/jhiccup/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1hsvi8wjh615fnjf75h7b5afp04chqcgvini30vfcn3m9a5icbgy";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of bin/jHiccup and bin/jHiccupLogProcessor
+  buildInputs = [ bashNonInteractive ];
+
   dontConfigure = true;
   buildPhase = ":";
   installPhase = ''
