From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nss: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 11:52:53 +0000
Message-ID: <605473.patch.a8c34e635dc9@nixpkgs.nixlore.dev>
In-Reply-To: <605473@nixpkgs.nixlore.dev>
References: <605473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605473/commits/a8c34e635dc99f83646228d49d3148c0cea58b10
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/libraries/nss/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index ac0f11d02d85..357be4ff7f88 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -8,6 +8,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   nspr,
   perl,
   installShellFiles,
@@ -43,6 +44,9 @@ stdenv.mkDerivation rec {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     perl
     ninja
@@ -55,6 +59,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of nss-config
     zlib
     sqlite
   ];
