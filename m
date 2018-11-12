From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetLogo: init 6.0.4
Date: Mon, 12 Nov 2018 17:51:23 +0000
Message-ID: <49376.c437971706@nixpkgs.nixlore.dev>
In-Reply-To: <49376@nixpkgs.nixlore.dev>
References: <49376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49376#issuecomment-437971706
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that they aren't distributing a desktop file, so usually it's best to generate one with `makeDesktopItem` and install it at the `installPhase`.

I went ahead and wrote a patch if you would like to include it:

```diff
diff --git a/pkgs/applications/science/misc/netlogo/default.nix b/pkgs/applications/science/misc/netlogo/default.nix
index 241fc6ed17c..40000f6e97e 100644
--- a/pkgs/applications/science/misc/netlogo/default.nix
+++ b/pkgs/applications/science/misc/netlogo/default.nix
@@ -1,4 +1,17 @@
-{ jre, stdenv, fetchurl, makeWrapper }:
+{ jre, stdenv, fetchurl, makeWrapper, makeDesktopItem }:
+
+let
+
+  netlogo = makeDesktopItem rec {
+    name = "netlogo";
+    exec = name;
+    icon = name;
+    comment = "A multi-agent programmable modeling environment";
+    desktopName = "NetLogo";
+    categories = "Science;";
+  };
+
+in
 
 stdenv.mkDerivation rec {
   name = "NetLogo-${version}";
@@ -9,16 +22,26 @@ stdenv.mkDerivation rec {
     sha256 = "0dcd9df4dfb218826a74f9df42163fa588908a1dfe58864106936f8dfb76acec";
   };
 
+  src1 = fetchurl {
+    name = "netlogo.png";
+    url = "https://netlogoweb.org/assets/images/desktopicon.png";
+    sha256 = "1i43lhr31lzva8d2r0dxpcgr58x496gb5vmb0h2da137ayvifar8";
+  };
+
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
-    mkdir -pv $out/share/netlogo
+    mkdir -pv $out/share/netlogo $out/share/icons/hicolor/256x256/apps $out/share/applications
     cp -rv app readme.md $out/share/netlogo
 
     # launcher with `cd` is required b/c otherwise the model library isn't usable
     makeWrapper "${jre}/bin/java" "$out/bin/netlogo" \
       --run "cd $out/share/netlogo/app" \
       --add-flags "-jar netlogo-${version}.jar"
+
+    cp $src1 $out/share/icons/hicolor/256x256/apps/netlogo.png
+    cp ${netlogo}/share/applications/* $out/share/applications
+    
   '';
 
   meta = with stdenv.lib; {

```
The addition of `src1` is just downloading a usable icon from their website.
