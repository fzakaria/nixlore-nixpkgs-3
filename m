From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] farbfeld: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:21:08 +0000
Message-ID: <605490.patch.0ac0ed2211bf@nixpkgs.nixlore.dev>
In-Reply-To: <605490@nixpkgs.nixlore.dev>
References: <605490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605490/commits/0ac0ed2211bf66d9ff62fea029f82cc261aa9b88
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/fa/farbfeld/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fa/farbfeld/package.nix b/pkgs/by-name/fa/farbfeld/package.nix
index a94ed6840c26..a6308b1a2f7f 100644
--- a/pkgs/by-name/fa/farbfeld/package.nix
+++ b/pkgs/by-name/fa/farbfeld/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   makeWrapper,
+  bashNonInteractive,
   file,
   libpng,
   libjpeg,
@@ -17,7 +18,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0ap7rcngffhdd57jw9j22arzkbrhwh0zpxhwbdfwl8fixlhmkpy7";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebang of 2ff
     libpng
     libjpeg
   ];
