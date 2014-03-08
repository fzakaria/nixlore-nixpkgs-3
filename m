From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] liferea: removed the "--disable-schemas-compile" configure option and stopped compiling the schemas manually
Date: Sat, 08 Mar 2014 18:43:10 +0000
Message-ID: <1899.patch.292a7976c1a1@nixpkgs.nixlore.dev>
In-Reply-To: <1899@nixpkgs.nixlore.dev>
References: <1899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1899/commits/292a7976c1a12a3d75c7798689f50b37d9641791
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/newsreaders/liferea/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/networking/newsreaders/liferea/default.nix b/pkgs/applications/networking/newsreaders/liferea/default.nix
index 0800a9102d8e..960f38286bb2 100644
--- a/pkgs/applications/networking/newsreaders/liferea/default.nix
+++ b/pkgs/applications/networking/newsreaders/liferea/default.nix
@@ -28,14 +28,10 @@ stdenv.mkDerivation rec {
     makeWrapper
   ];
 
-  configureFlags = [ "--disable-schemas-compile" ];
-
   preFixup = ''
     rm $out/share/icons/hicolor/icon-theme.cache'';
 
   postInstall  = ''
-    ${glib}/bin/glib-compile-schemas $out/share/glib-2.0/schemas/
-
     for f in "$out"/bin/*; do
       wrapProgram "$f" \
         --prefix PYTHONPATH : "$(toPythonPath $out):$(toPythonPath ${pygobject3})" \
