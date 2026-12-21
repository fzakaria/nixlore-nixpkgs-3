From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] findent: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 14:03:38 +0000
Message-ID: <605556.patch.8c8ded4cfd27@nixpkgs.nixlore.dev>
In-Reply-To: <605556@nixpkgs.nixlore.dev>
References: <605556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605556/commits/8c8ded4cfd27984cd52e8c30a72c3837f01f3ff6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/fi/findent/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fi/findent/package.nix b/pkgs/by-name/fi/findent/package.nix
index 694bc9c2acd5..32d59e55dc6d 100644
--- a/pkgs/by-name/fi/findent/package.nix
+++ b/pkgs/by-name/fi/findent/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   buildPackages,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,8 +15,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-N9ht5oJUO6VlXAOQfCiIwtZvKaBpndDZUffTJ7RnjSg=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+  # Shebang of wfindent
+  buildInputs = [ bashNonInteractive ];
+
   enableParallelBuilding = true;
 
   doCheck = true;
