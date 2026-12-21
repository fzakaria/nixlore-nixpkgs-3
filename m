From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pantheon.wingpanel: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:05:25 +0000
Message-ID: <605479.patch.eb21d888cb34@nixpkgs.nixlore.dev>
In-Reply-To: <605479@nixpkgs.nixlore.dev>
References: <605479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605479/commits/eb21d888cb34ad393594a10f2c8e8bf80bb857ab
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/desktops/pantheon/desktop/wingpanel/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/pantheon/desktop/wingpanel/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
index 2ceb5e30c23b..976fdd1b3861 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
@@ -15,6 +15,7 @@
   libgee,
   granite,
   gettext,
+  hicolor-icon-theme,
   mutter,
   wayland,
   json-glib,
@@ -41,8 +42,12 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gettext
+    hicolor-icon-theme # Populates XDG_ICON_DIRS from buildInputs
     meson
     ninja
     pkg-config
