From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] secilc: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 02:22:53 +0000
Message-ID: <606748.patch.5a0944331d60@nixpkgs.nixlore.dev>
In-Reply-To: <606748@nixpkgs.nixlore.dev>
References: <606748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606748/commits/5a0944331d60148c318983b6ac57e655bbc2dec6
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224022253.sfI7h02CEA9w4RtRa4uxiTd3apy41EA0QMOOJfAXBsc@z>

---
 pkgs/by-name/se/secilc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/secilc/package.nix b/pkgs/by-name/se/secilc/package.nix
index 49da0bfbcf1d..1af422b76709 100644
--- a/pkgs/by-name/se/secilc/package.nix
+++ b/pkgs/by-name/se/secilc/package.nix
@@ -12,12 +12,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "secilc";
-  version = "3.11";
+  version = "3.12.1";
   inherit (libsepol) se_url;
 
   src = fetchurl {
-    url = "${finalAttrs.se_url}/${finalAttrs.version}/secilc-${finalAttrs.version}.tar.gz";
-    hash = "sha256-H7feAF01rgrG/4+PyVXQihW1waZ+lhuX75h1dq8NsRo=";
+    url = "${finalAttrs.se_url}/v${finalAttrs.version}/secilc-${finalAttrs.version}.tar.gz";
+    hash = "sha256-qdLssOHGUaavGMPDVlmowDCnIn4QqM/o14rJljEYI9E=";
   };
 
   strictDeps = true;
