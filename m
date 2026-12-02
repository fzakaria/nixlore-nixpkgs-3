From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk_{4_1,6_0}: 2.54.3 -> 2.54.5
Date: Wed, 02 Dec 2026 19:52:46 +0000
Message-ID: <596781.patch.cf4ba36fef40@nixpkgs.nixlore.dev>
In-Reply-To: <596781@nixpkgs.nixlore.dev>
References: <596781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596781/commits/cf4ba36fef40ee3708be3e5668faf8188832135e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WebKit/WebKit/compare/webkitgtk-2.54.3...webkitgtk-2.54.5
Changelog: https://webkitgtk.org/2026/12/02/webkitgtk2.54.4-released.html
Changelog: https://webkitgtk.org/2026/12/14/webkitgtk2.54.5-released.html
Security advisory: https://webkitgtk.org/security/WSA-2026-0008.html
---
 pkgs/by-name/we/webkitgtk_6_0/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webkitgtk_6_0/package.nix b/pkgs/by-name/we/webkitgtk_6_0/package.nix
index e248510e3843..ae22c2c61745 100644
--- a/pkgs/by-name/we/webkitgtk_6_0/package.nix
+++ b/pkgs/by-name/we/webkitgtk_6_0/package.nix
@@ -86,7 +86,7 @@ in
 # https://webkitgtk.org/2024/10/04/webkitgtk-2.46.html recommends building with clang.
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "webkitgtk";
-  version = "2.54.3";
+  version = "2.54.5";
   name = "webkitgtk-${finalAttrs.version}+abi=${abiVersion}";
 
   outputs = [
@@ -101,7 +101,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://webkitgtk.org/releases/webkitgtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-J3nBtG+Idi6EAGUCcboURS3E4ws3BZmBVS2LVit9CGI=";
+    hash = "sha256-AGqEySxxp/Fo1Nzn24s8vnvZL+bLXIdWXNv9Vq7b17E=";
   };
 
   patches = lib.optionals clangStdenv.hostPlatform.isLinux [
