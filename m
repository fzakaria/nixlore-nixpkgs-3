From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] glib: add makeSchemaPath
Date: Mon, 26 Aug 2019 09:48:23 +0000
Message-ID: <67488.patch.b7fa07319660@nixpkgs.nixlore.dev>
In-Reply-To: <67488@nixpkgs.nixlore.dev>
References: <67488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67488/commits/b7fa07319660097fc07093cb36782f3d8be6d7d2
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index 48e65cc063b0..56c156d8639f 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -176,6 +176,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     gioModuleDir = "lib/gio/modules";
+    makeSchemaPath = dir: name: "${dir}/share/gsettings-schemas/${name}/glib-2.0/schemas";
     inherit flattenInclude;
     updateScript = gnome3.updateScript { packageName = "glib"; };
   };
