From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 0.25.2 -> 0.56.12
Date: Sun, 11 Nov 2018 02:49:13 +0000
Message-ID: <49685.c437639120@nixpkgs.nixlore.dev>
In-Reply-To: <49685@nixpkgs.nixlore.dev>
References: <49685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49685#issuecomment-437639120
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rht I've just checked and the attribute name is `brave` so can you reformat the commit msg to be?

```
brave: 0.25.2 -> 0.55.22
```

Also I went ahead and switched your path corrections to use `substituteInPlace`.
`substituteAll` is for something else see https://github.com/NixOS/nixpkgs/blob/4d1abc44199c8957105f538119c2d19d67aee26f/pkgs/stdenv/generic/setup.sh#L749
quoted everything, and made the derivation not explicitly declare `phases` as per #28910.
(probably add this to the commit msg)


```diff
diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index 24f606e5c3a..6a9726b3ec3 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -79,43 +79,44 @@ in stdenv.mkDerivation rec {
         sha256 = "0111wbzyp2n8s0yskzq7xp7ipv5l6nyqzjczhh23j8yagm084kki";
     };
 
-    phases = [ "unpackPhase" "installPhase" ];
+    dontConfigure = true;
+    dontBuild = true;
 
     nativeBuildInputs = [ dpkg ];
 
     unpackPhase = "dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner";
 
     installPhase = ''
-        mkdir -p $out
+        mkdir -p "$out"
 
-        cp -R usr/* $out
-        cp -R opt/ $out/opt
+        cp -R "usr/"* "$out"
+        cp -R "opt" "$out/opt"
 
-        export BINARYWRAPPER=$out/opt/brave.com/brave/brave-browser
+        export BINARYWRAPPER="$out/opt/brave.com/brave/brave-browser"
 
         # Fix path to bash in $BINARYWRAPPER
-        substituteInPlace $BINARYWRAPPER \
-            --replace /bin/bash ${stdenv.shell}
+        substituteInPlace "$BINARYWRAPPER" \
+            --replace "/bin/bash" "${stdenv.shell}"
 
-        ln -sf $BINARYWRAPPER $out/bin/brave-browser
+        ln -sf "$BINARYWRAPPER" "$out/bin/brave-browser"
 
         patchelf \
             --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-            --set-rpath "${rpath}" $out/opt/brave.com/brave/brave
+            --set-rpath "${rpath}" "$out/opt/brave.com/brave/brave"
 
         # Fix paths
-        substituteAllInPlace $out/share/applications/brave-browser.desktop \
-            --replace /usr/bin/brave-browser $out/bin/brave-browser
-        substituteAllInPlace $out/share/gnome-control-center/default-apps/brave-browser.xml \
-            --replace /opt/brave.com $out/opt/brave.com
-        substituteAllInPlace $out/share/menu/brave-browser.menu \
-            --replace /opt/brave.com $out/opt/brave.com
-        substituteAllInPlace $out/opt/brave.com/brave/default-app-block \
-            --replace /opt/brave.com $out/opt/brave.com
+        substituteInPlace "$out/share/applications/brave-browser.desktop" \
+            --replace "/usr/bin/brave-browser" "$out/bin/brave-browser"
+        substituteInPlace "$out/share/gnome-control-center/default-apps/brave-browser.xml" \
+            --replace "/opt/brave.com" "$out/opt/brave.com"
+        substituteInPlace "$out/share/menu/brave-browser.menu" \
+            --replace "/opt/brave.com" "$out/opt/brave.com"
+        substituteInPlace "$out/opt/brave.com/brave/default-app-block" \
+            --replace "/opt/brave.com" "$out/opt/brave.com"
 
         # Replace xdg-settings and xdg-mime
-        ln -sf ${xdg_utils}/bin/xdg-settings $out/opt/brave.com/brave/xdg-settings
-        ln -sf ${xdg_utils}/bin/xdg-mime $out/opt/brave.com/brave/xdg-mime
+        ln -sf "${xdg_utils}/bin/xdg-settings" "$out/opt/brave.com/brave/xdg-settings"
+        ln -sf "${xdg_utils}/bin/xdg-mime" "$out/opt/brave.com/brave/xdg-mime"
     '';
 
     meta = with stdenv.lib; {
```
