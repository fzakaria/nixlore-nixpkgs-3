From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libfolia: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:36:47 +0000
Message-ID: <605500.patch.2f2e44beb207@nixpkgs.nixlore.dev>
In-Reply-To: <605500@nixpkgs.nixlore.dev>
References: <605500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605500/commits/2f2e44beb207dbd8e2381963335826355c0732ec
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libfolia/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfolia/package.nix b/pkgs/by-name/li/libfolia/package.nix
index e7ec14c607b9..6f954fcffd2a 100644
--- a/pkgs/by-name/li/libfolia/package.nix
+++ b/pkgs/by-name/li/libfolia/package.nix
@@ -26,14 +26,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6GkySWGw5bJQkIRaYnrCch7ave3A8j2aY4GG79PwyrU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    libtool
+    autoconf-archive
   ];
   buildInputs = [
     bzip2
-    libtool
-    autoconf-archive
     libtar
     libxml2
     icu
