From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yad: fix (remove) icon-theme.cache
Date: Thu, 09 Jan 2014 21:06:32 +0000
Message-ID: <1480.patch.aa1a4e8ba964@nixpkgs.nixlore.dev>
In-Reply-To: <1480@nixpkgs.nixlore.dev>
References: <1480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1480/commits/aa1a4e8ba964964cc91d3469c51dbddd84eec37f
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/yad/default.nix b/pkgs/tools/misc/yad/default.nix
index ed22f1a43a42..fcdf5095d70f 100644
--- a/pkgs/tools/misc/yad/default.nix
+++ b/pkgs/tools/misc/yad/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig intltool ];
 
+  preFixup = "rm $out/share/icons/hicolor/icon-theme.cache";
+
   meta = {
     homepage = "http://code.google.com/p/yad/";
     description = "Yad (yet another dialog) is a GUI dialog tool for shell scripts";
