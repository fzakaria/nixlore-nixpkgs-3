From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] findbugs: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:21:09 +0000
Message-ID: <605490.patch.90eb01a10d15@nixpkgs.nixlore.dev>
In-Reply-To: <605490@nixpkgs.nixlore.dev>
References: <605490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605490/commits/90eb01a10d159e55db550d34be13a027a6e71ad5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/fi/findbugs/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fi/findbugs/package.nix b/pkgs/by-name/fi/findbugs/package.nix
index c07d7d094bd8..5aae3c39c7c2 100644
--- a/pkgs/by-name/fi/findbugs/package.nix
+++ b/pkgs/by-name/fi/findbugs/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "06b46fz4nid7qvm36r66zw01fr87y4jyz21ixw27b8hkqah0s3p8";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of the scripts in libexec/findbugs/bin
+  buildInputs = [ bashNonInteractive ];
+
   buildPhase = ''
     substituteInPlace bin/findbugs --replace /bin/pwd pwd
   '';
