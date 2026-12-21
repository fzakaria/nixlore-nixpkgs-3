From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mbt: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:36:48 +0000
Message-ID: <605500.patch.0c42dc98e8ed@nixpkgs.nixlore.dev>
In-Reply-To: <605500@nixpkgs.nixlore.dev>
References: <605500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605500/commits/0c42dc98e8ed67be2884965a7aa9f3d4bd2ea56d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/mb/mbt/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mb/mbt/package.nix b/pkgs/by-name/mb/mbt/package.nix
index 608bad06e32b..2090c1dcc73d 100644
--- a/pkgs/by-name/mb/mbt/package.nix
+++ b/pkgs/by-name/mb/mbt/package.nix
@@ -27,15 +27,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-GBjLkQV+y3x+b+Jw0/Ni3q6zM03Ilk4IgGMteKq+cM0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    autoconf-archive
   ];
   buildInputs = [
     bzip2
     libtar
     libtool
-    autoconf-archive
     libxml2
     icu
     ticcutils
