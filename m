From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <goibhniu@fsfe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Copy bonobo defs
Date: Fri, 24 Aug 2012 22:09:15 +0000
Message-ID: <115.patch.2ed8474403a3@nixpkgs.nixlore.dev>
In-Reply-To: <115@nixpkgs.nixlore.dev>
References: <115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115/commits/2ed8474403a39336a7d4351eb540a71740290942
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python-rsvg will fail to build if if can't find the bonobo defs files
---
 pkgs/desktops/gnome-2/bindings/gnome-python/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome-2/bindings/gnome-python/default.nix b/pkgs/desktops/gnome-2/bindings/gnome-python/default.nix
index c65c8b98c6ac..123b481a830b 100644
--- a/pkgs/desktops/gnome-2/bindings/gnome-python/default.nix
+++ b/pkgs/desktops/gnome-2/bindings/gnome-python/default.nix
@@ -25,7 +25,9 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     python waf install
+    cp bonobo/* $out/share/pygtk/2.0/defs/
   '';
+  
 
   buildInputs = [ python pkgconfig pygobject pygtk glib gtk GConf libgnome pythonDBus ];
 
