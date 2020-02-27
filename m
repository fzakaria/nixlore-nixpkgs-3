From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matcha: install firefox theme at the doc dir
Date: Thu, 27 Feb 2020 18:53:16 +0000
Message-ID: <81201.patch.9edb3b6e218f@nixpkgs.nixlore.dev>
In-Reply-To: <81201@nixpkgs.nixlore.dev>
References: <81201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81201/commits/9edb3b6e218fc162f29ce0a3a46fed6f54963df3
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/matcha/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/themes/matcha/default.nix b/pkgs/data/themes/matcha/default.nix
index b7f146ed69ec..e1a383fb10b7 100644
--- a/pkgs/data/themes/matcha/default.nix
+++ b/pkgs/data/themes/matcha/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/themes
     name= ./install.sh -d $out/share/themes
     install -D -t $out/share/gtksourceview-3.0/styles src/extra/gedit/matcha.xml
+    mkdir -p $out/share/doc/${pname}
+    cp -a src/extra/firefox $out/share/doc/${pname}
   '';
 
   meta = with stdenv.lib; {
