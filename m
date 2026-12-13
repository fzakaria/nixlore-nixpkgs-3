From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] rhino: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:27:11 +0000
Message-ID: <602002.patch.ce46eebd100a@nixpkgs.nixlore.dev>
In-Reply-To: <602002@nixpkgs.nixlore.dev>
References: <602002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602002/commits/ce46eebd100ad03ca7ffd3ad2f4abdd263fa2cea
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/rh/rhino/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rh/rhino/package.nix b/pkgs/by-name/rh/rhino/package.nix
index d28164c8937e..fdb13a877938 100644
--- a/pkgs/by-name/rh/rhino/package.nix
+++ b/pkgs/by-name/rh/rhino/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s "js-$pkgver.jar" "$out/share/java/js.jar"
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Implementation of JavaScript written in Java";
 
