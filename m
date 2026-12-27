From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libmemcached: enable structuredAttrs
Date: Sun, 27 Dec 2026 10:34:16 +0000
Message-ID: <607988.patch.a5da7ed4a02f@nixpkgs.nixlore.dev>
In-Reply-To: <607988@nixpkgs.nixlore.dev>
References: <607988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607988/commits/a5da7ed4a02f5cdbfd2f5614e1f3b965d74b7555
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmemcached/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libmemcached/package.nix b/pkgs/by-name/li/libmemcached/package.nix
index 9104ff29fc83..2816df5ca7ce 100644
--- a/pkgs/by-name/li/libmemcached/package.nix
+++ b/pkgs/by-name/li/libmemcached/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     "memcached_regression_lp583031"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/awesomized/libmemcached";
     changelog = "https://github.com/awesomized/libmemcached/blob/${finalAttrs.src.tag}/ChangeLog-${lib.versions.majorMinor finalAttrs.version}.md";
