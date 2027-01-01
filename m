From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk_{4_1,6_0}: 2.54.3 -> 2.54.6
Date: Fri, 01 Jan 2027 23:18:13 +0000
Message-ID: <610350.patch.d257e56e9669@nixpkgs.nixlore.dev>
In-Reply-To: <610350@nixpkgs.nixlore.dev>
References: <610350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610350/commits/d257e56e9669013213a354cc5d6f698c620b1186
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WebKit/WebKit/compare/webkitgtk-2.54.3...webkitgtk-2.54.6
Changelog: https://webkitgtk.org/2026/12/02/webkitgtk2.54.4-released.html
Changelog: https://webkitgtk.org/2026/12/14/webkitgtk2.54.5-released.html
Changelog: https://webkitgtk.org/2026/12/23/webkitgtk2.54.6-released.html
Security advisory: https://webkitgtk.org/security/WSA-2026-0008.html

(cherry picked from commit f3ced5a9633c691a3c34264bcdc9d91d39987010)
---
 pkgs/by-name/we/webkitgtk_6_0/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webkitgtk_6_0/package.nix b/pkgs/by-name/we/webkitgtk_6_0/package.nix
index e248510e3843..ef2c540fcb92 100644
--- a/pkgs/by-name/we/webkitgtk_6_0/package.nix
+++ b/pkgs/by-name/we/webkitgtk_6_0/package.nix
@@ -86,7 +86,7 @@ in
 # https://webkitgtk.org/2024/10/04/webkitgtk-2.46.html recommends building with clang.
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "webkitgtk";
-  version = "2.54.3";
+  version = "2.54.6";
   name = "webkitgtk-${finalAttrs.version}+abi=${abiVersion}";
 
   outputs = [
@@ -101,7 +101,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://webkitgtk.org/releases/webkitgtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-J3nBtG+Idi6EAGUCcboURS3E4ws3BZmBVS2LVit9CGI=";
+    hash = "sha256-gFqpCHCpTCKDLPJjCsuSrz6e9/yJkrxwE0xENIPRyhs=";
   };
 
   patches = lib.optionals clangStdenv.hostPlatform.isLinux [
