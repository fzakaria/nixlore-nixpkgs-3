From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbacktrace: enable strictDeps, enable structuredAttrs
Date: Wed, 16 Dec 2026 18:21:46 +0000
Message-ID: <603322.patch.157af70b6f1e@nixpkgs.nixlore.dev>
In-Reply-To: <603322@nixpkgs.nixlore.dev>
References: <603322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603322/commits/157af70b6f1e4a1c7fef6ca787ccc85b9de9f322
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbacktrace/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libbacktrace/package.nix b/pkgs/by-name/li/libbacktrace/package.nix
index 376c00e88f08..a8b1c9991544 100644
--- a/pkgs/by-name/li/libbacktrace/package.nix
+++ b/pkgs/by-name/li/libbacktrace/package.nix
@@ -72,6 +72,8 @@ stdenv.mkDerivation {
     autoreconfHook
   ];
 
+  strictDeps = true;
+
   configureFlags = [
     (lib.enableFeature enableStatic "static")
     (lib.enableFeature enableShared "shared")
@@ -84,9 +86,7 @@ stdenv.mkDerivation {
   #
   # We only want this affecting the build. It could mess up configure
   # scripts if we defined it for the entire derivation.
-  #
-  # TODO use `lib.optionalString` at the cost of some rebuilds.
-  makeFlags = if enableShared && stdenv.hostPlatform.isPE then "LDFLAGS=-no-undefined" else null;
+  makeFlags = lib.optional (enableShared && stdenv.hostPlatform.isPE) "LDFLAGS=-no-undefined";
 
   doCheck = stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl;
 
@@ -94,6 +94,8 @@ stdenv.mkDerivation {
     updateScript = unstableGitUpdater { };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "C library that may be linked into a C/C++ program to produce symbolic backtraces";
     homepage = "https://github.com/ianlancetaylor/libbacktrace";
