From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] docbook-xsl-nons: switch to SRI hash
Date: Sun, 20 Dec 2026 18:43:26 +0000
Message-ID: <605159.patch.f2fcf7dbd283@nixpkgs.nixlore.dev>
In-Reply-To: <605159@nixpkgs.nixlore.dev>
References: <605159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605159/commits/f2fcf7dbd2835b30660fee9cce0f8984d052753d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook-xsl-nons/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docbook-xsl-nons/package.nix b/pkgs/by-name/do/docbook-xsl-nons/package.nix
index bbc6f6f18389..b0449b2850a7 100644
--- a/pkgs/by-name/do/docbook-xsl-nons/package.nix
+++ b/pkgs/by-name/do/docbook-xsl-nons/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/docbook/xslt10-stylesheets/releases/download/release%2F${finalAttrs.version}/docbook-xsl-nons-${finalAttrs.version}.tar.bz2";
-    sha256 = "00i1hdyxim8jymv2dz68ix3wbs5w6isxm8ijb03qk3vs1g59x2zf";
+    hash = "sha256-7oueygt6j4kHWDKi2nU0vOjFR4/I/CZ29RLV2H2DIQI=";
   };
 
   patches = [
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/docbook/xslt10-stylesheets/pull/37
     (fetchpatch {
       url = "https://src.fedoraproject.org/rpms/docbook-style-xsl/raw/e3ae7a97ed1d185594dd35954e1a02196afb205a/f/docbook-style-xsl-non-recursive-string-subst.patch";
-      sha256 = "0lrjjg5kpwwmbhkxzz6i5zmimb6lsvrrdhzc2qgjmb3r6jnsmii3";
+      hash = "sha256-I8aqrTR5rCofFuzDlvPW1Kwa6y/R/N8nXJXzO8uTMlM=";
       stripLen = "1";
     })
 
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://sourceforge.net/p/docbook/bugs/1385/
     (fetchpatch {
       url = "https://github.com/docbook/xslt10-stylesheets/commit/07631601e6602bc49b8eac3aab9d2b35968d3e7a.patch";
-      sha256 = "0igfhcr6hzcydqsnjsd181h5yl3drjnrwdmxcybr236m8255vkq3";
+      hash = "sha256-A89dikDVDJGXZ702nq3MbVBfYEChaWk1bp59aDKD7kU=";
       stripLen = "1";
     })
 
