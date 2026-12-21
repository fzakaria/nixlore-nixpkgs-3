From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faugus-launcher: gst-plugins-bad
Date: Mon, 21 Dec 2026 21:50:10 +0000
Message-ID: <605730.patch.35462f8cb936@nixpkgs.nixlore.dev>
In-Reply-To: <605730@nixpkgs.nixlore.dev>
References: <605730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605730/commits/35462f8cb936e8c124b606084a5ea781d56de69d
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Video requires WebVTT encoder
---
 pkgs/by-name/fa/faugus-launcher/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index b65695a00db3..0c21326bb7d5 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -68,6 +68,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     webkitgtk_6_0
   ]
   ++ (with gst_all_1; [
+    gst-plugins-bad
     gst-plugins-base
     gst-plugins-good
     gstreamer
