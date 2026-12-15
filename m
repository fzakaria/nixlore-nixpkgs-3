From: "Racci" <me@racci.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lycheeslicer: 7.6.6 -> 8.0.7
Date: Tue, 15 Dec 2026 12:39:28 +0000
Message-ID: <602754.patch.21c6fe7b805f@nixpkgs.nixlore.dev>
In-Reply-To: <602754@nixpkgs.nixlore.dev>
References: <602754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602754/commits/21c6fe7b805fc3cb06db5339eaa68a83d963322b
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lycheeslicer/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index 4e1ffac76ba4..2930bc07b9fc 100644
--- a/pkgs/by-name/ly/lycheeslicer/package.nix
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -9,11 +9,11 @@
 }:
 let
   pname = "lycheeslicer";
-  version = "7.6.6";
+  version = "8.0.7";
 
   src = fetchurl {
-    url = "https://mango-lychee.nyc3.cdn.digitaloceanspaces.com/LycheeSlicer-${version}.AppImage";
-    hash = "sha256-eDMhA8fCD++BYK58t4/2XUlzrhcwtbAuOzRsThQAiVs=";
+    url = "https://mango-lychee.nyc3.cdn.digitaloceanspaces.com/LycheeSlicer-${version}-linux-x86_64.GLIBC-235.AppImage";
+    hash = "sha256-RiaP0u6oKTz5BVlEAVKdUbiKjnQ/Fzf9xmxqHQHfl6o=";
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
