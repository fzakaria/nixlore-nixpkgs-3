From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ibus-with-plugins: add glib to preserve gsettings schemas
Date: Sun, 23 Aug 2026 12:55:32 +0000
Message-ID: <555734.patch.d328de41b57d@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734/commits/d328de41b57dcb163d43253927dfe0631f710285
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260823125532.tDfgktA7Vg5bcie9owmOSTDZl2qutPSPJFOGIz19S30@z>

With strictDeps the propagated glib from ibus no longer implicitly
is a native input as well.
---
 pkgs/by-name/ib/ibus-with-plugins/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ib/ibus-with-plugins/package.nix b/pkgs/by-name/ib/ibus-with-plugins/package.nix
index 0166fa777d70..71113e703cf4 100644
--- a/pkgs/by-name/ib/ibus-with-plugins/package.nix
+++ b/pkgs/by-name/ib/ibus-with-plugins/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildEnv,
   makeWrapper,
+  glib,
   dconf,
   hicolor-icon-theme,
   ibus,
@@ -29,6 +30,7 @@ buildEnv {
 
   nativeBuildInputs = [
     makeWrapper
+    glib
   ];
 
   buildInputs = [ ibus ] ++ plugins;
