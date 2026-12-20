From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] docbook-xsl-ns: switch to SRI hash format
Date: Sun, 20 Dec 2026 18:43:27 +0000
Message-ID: <605159.patch.00202520b7e6@nixpkgs.nixlore.dev>
In-Reply-To: <605159@nixpkgs.nixlore.dev>
References: <605159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605159/commits/00202520b7e6de7e19df8ac2b32830a2e2c6e4e4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook-xsl-ns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docbook-xsl-ns/package.nix b/pkgs/by-name/do/docbook-xsl-ns/package.nix
index 4232dade03a4..e19f47d2dfdd 100644
--- a/pkgs/by-name/do/docbook-xsl-ns/package.nix
+++ b/pkgs/by-name/do/docbook-xsl-ns/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/docbook/xslt10-stylesheets/releases/download/release%2F${finalAttrs.version}/docbook-xsl-${finalAttrs.version}.tar.bz2";
-    sha256 = "0wd33z41kdsybyx3ay21w6bdlmgpd9kyn3mr5y520lsf8km28r9i";
+    hash = "sha256-MWUk6kROUyCKL7kO62dq91XaluFBeDW6X163Gcgfo3E=";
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
 
