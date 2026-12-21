From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] irods: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:25:13 +0000
Message-ID: <605533.patch.d65bfd0afb52@nixpkgs.nixlore.dev>
In-Reply-To: <605533@nixpkgs.nixlore.dev>
References: <605533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605533/commits/d65bfd0afb52abf53f9e85a14031b9d3d72e6b77
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ir/irods/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ir/irods/package.nix b/pkgs/by-name/ir/irods/package.nix
index bee151186570..4638c9a8f317 100644
--- a/pkgs/by-name/ir/irods/package.nix
+++ b/pkgs/by-name/ir/irods/package.nix
@@ -2,10 +2,12 @@
   lib,
   llvmPackages,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   ninja,
   bison,
   flex,
+  python3,
   libarchive,
   pam,
   unixodbc,
@@ -31,6 +33,9 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-gYwuXWRf5MZv3CTUq/RDlU9Ekbw4jZJmSgWRBKqdKJo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -39,6 +44,9 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of packaging/*.sh, scripts/*.sh and hello.template
+    python3 # Shebangs of scripts/*.py
+    flex # FlexLexer.h
     libarchive
     pam
     unixodbc
