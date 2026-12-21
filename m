From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] gnome-common: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:08:31 +0000
Message-ID: <605482.patch.2182e1d86ea4@nixpkgs.nixlore.dev>
In-Reply-To: <605482@nixpkgs.nixlore.dev>
References: <605482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605482/commits/2182e1d86ea42fb67d36dd5c2183f6928d580897
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/gn/gnome-common/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-common/package.nix b/pkgs/by-name/gn/gnome-common/package.nix
index d236eefc72c6..4a1e8b158fa6 100644
--- a/pkgs/by-name/gn/gnome-common/package.nix
+++ b/pkgs/by-name/gn/gnome-common/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   which,
   gnome,
   autoconf,
@@ -21,6 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = gnome.updateScript { packageName = "gnome-common"; };
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of gnome-autogen.sh
+  buildInputs = lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
+
   propagatedBuildInputs = [
     which
     autoconf
