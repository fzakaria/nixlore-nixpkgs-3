From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vips: propagate glib
Date: Wed, 04 Mar 2020 00:38:48 +0000
Message-ID: <81664.patch.658b4914f396@nixpkgs.nixlore.dev>
In-Reply-To: <81664@nixpkgs.nixlore.dev>
References: <81664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81664/commits/658b4914f3968e388a930438897875544ecbe7ab
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The .pc file has gobject-2.0 in Requires
---
 pkgs/tools/graphics/vips/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/graphics/vips/default.nix b/pkgs/tools/graphics/vips/default.nix
index 190cc6f0d297..8812a632966d 100644
--- a/pkgs/tools/graphics/vips/default.nix
+++ b/pkgs/tools/graphics/vips/default.nix
@@ -72,6 +72,11 @@ stdenv.mkDerivation rec {
     expat
   ] ++ stdenv.lib.optional stdenv.isDarwin ApplicationServices;
 
+  # Required by .pc file
+  propagatedBuildInputs = [
+    glib
+  ];
+
   autoreconfPhase = ''
     NOCONFIGURE=1 ./autogen.sh
   '';
