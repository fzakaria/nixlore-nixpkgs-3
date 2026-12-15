From: "Racci" <me@racci.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lycheeslicer: 7.6.6 -> 8.0.8
Date: Tue, 15 Dec 2026 12:39:28 +0000
Message-ID: <602754.patch.d7f0090fbe3a@nixpkgs.nixlore.dev>
In-Reply-To: <602754@nixpkgs.nixlore.dev>
References: <602754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602754/commits/d7f0090fbe3a7362f079a24a321a4b047a3aaa8f
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lycheeslicer/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index 4e1ffac76ba4..b10336c69567 100644
--- a/pkgs/by-name/ly/lycheeslicer/package.nix
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -9,11 +9,11 @@
 }:
 let
   pname = "lycheeslicer";
-  version = "7.6.6";
+  version = "8.0.8";
 
   src = fetchurl {
-    url = "https://mango-lychee.nyc3.cdn.digitaloceanspaces.com/LycheeSlicer-${version}.AppImage";
-    hash = "sha256-eDMhA8fCD++BYK58t4/2XUlzrhcwtbAuOzRsThQAiVs=";
+    url = "https://mango-lychee.nyc3.cdn.digitaloceanspaces.com/LycheeSlicer-${version}-linux-x86_64.AppImage";
+    hash = "sha256-TkKWMQ6OMfdjTHOXEohitqMun3jAo9pYHVpzyPhSV6k=";
   };
 
   desktopItem = makeDesktopItem {
@@ -44,6 +44,12 @@ appimageTools.wrapType2 {
     install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*
   '';
 
+  extraBwrapArgs = [
+    "--tmpfs /var/lib"
+    "--dir /var/lib/dbus"
+    "--ro-bind /etc/machine-id /var/lib/dbus/machine-id"
+  ];
+
   extraPkgs = _: [
     libxshmfence
     wayland
