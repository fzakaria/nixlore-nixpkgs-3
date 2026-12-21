From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pantheon.elementary-icon-theme: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:05:26 +0000
Message-ID: <605479.patch.3f5bff783a59@nixpkgs.nixlore.dev>
In-Reply-To: <605479@nixpkgs.nixlore.dev>
References: <605479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605479/commits/3f5bff783a59c6f02af33f8ac79cc0327a5d29f0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../pantheon/artwork/elementary-icon-theme/default.nix        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix b/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix
index fdacba58af80..75d8f103740c 100644
--- a/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix
+++ b/pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix
@@ -23,8 +23,12 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-WrZxhr7ybIx9CK5zG5Fq6udPt+0HRQIPSwxkCF2tPps=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gtk3
+    hicolor-icon-theme # Setup hook symlinks inherited parent icon themes
     librsvg
     meson
     ninja
