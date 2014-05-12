From: "Luca Bruno" <lucabru@src.gnome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uzbl: Add gsettings_desktop_schemas as build input. Closes #2332
Date: Mon, 12 May 2014 08:34:32 +0000
Message-ID: <2624.patch.f63b1038e9f8@nixpkgs.nixlore.dev>
In-Reply-To: <2624@nixpkgs.nixlore.dev>
References: <2624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2624/commits/f63b1038e9f8c9948340f6a13722091225be3ccc
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/uzbl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/uzbl/default.nix b/pkgs/applications/networking/browsers/uzbl/default.nix
index 81b4f5c01d9a..318b95763920 100644
--- a/pkgs/applications/networking/browsers/uzbl/default.nix
+++ b/pkgs/applications/networking/browsers/uzbl/default.nix
@@ -35,5 +35,5 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig python makeWrapper ];
 
-  buildInputs = [ webkit pygtk ];
+  buildInputs = [ gsettings_desktop_schemas webkit pygtk ];
 }
