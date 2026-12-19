From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/22] libfive: install desktop entry
Date: Sat, 19 Dec 2026 14:19:43 +0000
Message-ID: <604678.patch.e24772741388@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/e24772741388641a4880ed06c12c9c0e4e920bb7
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/li/libfive/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libfive/package.nix b/pkgs/by-name/li/libfive/package.nix
index 85126650fd95..c39427a7fd1d 100644
--- a/pkgs/by-name/li/libfive/package.nix
+++ b/pkgs/by-name/li/libfive/package.nix
@@ -98,6 +98,11 @@ stdenv.mkDerivation {
       # Create links so Studio can find the bindings.
       mkdir -p "$out/libfive/bind"
       ln -s "$out/${python3.sitePackages}" "$out/libfive/bind/python"
+
+      install -Dm644 ../studio/deploy/linux/Studio.desktop -t $out/share/applications
+      echo "Icon=libfive-studio" >> $out/share/applications/Studio.desktop
+      install -Dm644 ../studio/deploy/icon/icon.svg \
+        $out/share/icons/hicolor/scalable/apps/libfive-studio.svg
     '';
 
   pythonImportsCheck = [
