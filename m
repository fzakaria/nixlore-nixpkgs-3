From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] tnat64: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:18:52 +0000
Message-ID: <605529.patch.64c3f69a999b@nixpkgs.nixlore.dev>
In-Reply-To: <605529@nixpkgs.nixlore.dev>
References: <605529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605529/commits/64c3f69a999bb5ac7cd23f6967c06b9b194dd108
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/tn/tnat64/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tn/tnat64/package.nix b/pkgs/by-name/tn/tnat64/package.nix
index 9c5eb59c524b..62f6980bed43 100644
--- a/pkgs/by-name/tn/tnat64/package.nix
+++ b/pkgs/by-name/tn/tnat64/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,7 +18,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   configureFlags = [ "--libdir=$(out)/lib" ];
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [ autoreconfHook ];
+  # Shebang of tnat64
+  buildInputs = [ bashNonInteractive ];
 
   meta = {
     description = "IPv4 to IPv6 interceptor";
