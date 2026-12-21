From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] virt-what: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:22:06 +0000
Message-ID: <605532.patch.3449a927affd@nixpkgs.nixlore.dev>
In-Reply-To: <605532@nixpkgs.nixlore.dev>
References: <605532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605532/commits/3449a927affda4758eb846b2b3a4aa1ac417aacd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/vi/virt-what/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/vi/virt-what/package.nix b/pkgs/by-name/vi/virt-what/package.nix
index 7fd223af9cb3..f5bf3a0f0c62 100644
--- a/pkgs/by-name/vi/virt-what/package.nix
+++ b/pkgs/by-name/vi/virt-what/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-1Nm9nUrlkJVZdEP6xmNJUxXH60MwuHKqXwYt84rGm/E=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/virt-what
+  buildInputs = [ bashNonInteractive ];
+
   meta = {
     description = "Detect if running in a virtual machine and prints its type";
     homepage = "https://people.redhat.com/~rjones/virt-what/";
