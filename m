From: "Keith Pine" <keith.pine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] scantpaper: install Appstream metainfo
Date: Sun, 27 Dec 2026 08:58:35 +0000
Message-ID: <607963.patch.e4dcb2707f54@nixpkgs.nixlore.dev>
In-Reply-To: <607963@nixpkgs.nixlore.dev>
References: <607963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607963/commits/e4dcb2707f541aae2c6189ec905a524d04bd0e3a
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/574149

(cherry picked from commit 44e68d6a5dd8ce547d7b5d82f1fc2ff0048d2a92)
---
 pkgs/by-name/sc/scantpaper/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index 7a77b50abdae..590785ffbf50 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -133,6 +133,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     install -Dm444 \
       org.scantpaper.desktop \
       $out/share/applications/org.scantpaper.desktop
+
+    install -Dm644 org.scantpaper.desktop.metainfo.xml -t $out/share/metainfo
   '';
 
   meta = {
