From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libva: populate bin output
Date: Sat, 06 Feb 2016 13:56:27 +0000
Message-ID: <12845.patch.735851e22287@nixpkgs.nixlore.dev>
In-Reply-To: <12845@nixpkgs.nixlore.dev>
References: <12845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12845/commits/735851e222875fdb7d696777ecf376235edc8bbd
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The full build was not populating the bin output correctly because of
the use of `make DESTDIR=$(out)`.
---
 pkgs/development/libraries/libva/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
index e04c3b9828d8..239c35d9b937 100644
--- a/pkgs/development/libraries/libva/default.nix
+++ b/pkgs/development/libraries/libva/default.nix
@@ -21,15 +21,18 @@ stdenv.mkDerivation rec {
 
   configureFlags = lib.optionals (!minimal) [
     "--with-drivers-path=${mesa_noglu.driverLink}/lib/dri"
-     "--enable-glx" 
-   ];
+    "--enable-glx"
+  ];
 
-   installFlags = lib.optional (!minimal) "DESTDIR=$(out)";
+  installFlags = lib.optional (!minimal) "DESTDIR=$(out)";
 
   postInstall = lib.optionalString (!minimal) ''
     cp -r $out/${mesa_noglu.driverLink}/* $out
     cp -r $out/$out/* $out
     rm -rf $out/run $out/$(echo "$out" | cut -d "/" -f2)
+
+    mkdir -p "$bin"
+    moveToOutput bin "$bin"
   '';
 
   meta = with stdenv.lib; {
