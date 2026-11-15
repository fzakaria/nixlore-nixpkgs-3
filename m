From: "Keith Pine" <keith.pine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] scantpaper: install Appstream metainfo
Date: Sun, 15 Nov 2026 04:45:21 +0000
Message-ID: <588469.patch.44e68d6a5dd8@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469/commits/44e68d6a5dd8ce547d7b5d82f1fc2ff0048d2a92
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/574149
---
 pkgs/by-name/sc/scantpaper/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index 66ce549ae6f7..3f4659be1cbc 100644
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
