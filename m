From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evolution-data-server: install gsettings schemas
Date: Mon, 11 Nov 2019 13:57:55 +0000
Message-ID: <73222.patch.af70592bf9e0@nixpkgs.nixlore.dev>
In-Reply-To: <73222@nixpkgs.nixlore.dev>
References: <73222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73222/commits/af70592bf9e04dfa5977e415108548ad1852c2d8
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/core/evolution-data-server/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/gnome-3/core/evolution-data-server/default.nix b/pkgs/desktops/gnome-3/core/evolution-data-server/default.nix
index fa70ecea264a..6a9a7c64421c 100644
--- a/pkgs/desktops/gnome-3/core/evolution-data-server/default.nix
+++ b/pkgs/desktops/gnome-3/core/evolution-data-server/default.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation rec {
     "-DINCLUDE_INSTALL_DIR=${placeholder "dev"}/include"
   ];
 
+  postFixup = ''
+    cp -r $out/share/gsettings-schemas/${pname}-${version}/glib-2.0/schemas $out/share/glib-2.0/schemas
+  '';
+
   passthru = {
     updateScript = gnome3.updateScript {
       packageName = "evolution-data-server";
