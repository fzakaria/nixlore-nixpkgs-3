From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] enlightenment.ecrire: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:43:01 +0000
Message-ID: <605503.patch.a343ec2f4944@nixpkgs.nixlore.dev>
In-Reply-To: <605503@nixpkgs.nixlore.dev>
References: <605503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605503/commits/a343ec2f49448d523da4cc5f39cf3f773515af09
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/desktops/enlightenment/ecrire/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/enlightenment/ecrire/default.nix b/pkgs/desktops/enlightenment/ecrire/default.nix
index 8d90423c3212..b2a5abc3ebfb 100644
--- a/pkgs/desktops/enlightenment/ecrire/default.nix
+++ b/pkgs/desktops/enlightenment/ecrire/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  gettext,
   meson,
   ninja,
   pkg-config,
@@ -18,7 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2WRZh5DVsmdn4ht9vAnKFoZ/Uw1Q+jY8dpT9PFCZX98=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    gettext
     meson
     ninja
     pkg-config
