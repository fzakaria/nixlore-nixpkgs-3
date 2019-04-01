From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Mon, 01 Apr 2019 16:59:59 +0000
Message-ID: <58634.rc270962228@nixpkgs.nixlore.dev>
In-Reply-To: <58634.rc270686223@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev> <58634.rc270686223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#discussion_r270962228
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-daemon/default.nix b/pkgs/desktops/deepin/dde-daemon/default.nix
> @@ -78,6 +94,9 @@ buildGoPackage rec {
>    installPhase = ''
>      make install PREFIX="$out" -C go/src/${goPackagePath}
>      remove-references-to -t ${go} $out/lib/deepin-daemon/*
> +    wrapProgram $out/lib/deepin-daemon/dde-session-daemon \

This should work
```diff
diff --git a/pkgs/desktops/deepin/dde-daemon/default.nix b/pkgs/desktops/deepin/dde-daemon/default.nix
index 7271ce8c0b2..2690547f0a9 100644
--- a/pkgs/desktops/deepin/dde-daemon/default.nix
+++ b/pkgs/desktops/deepin/dde-daemon/default.nix
@@ -4,7 +4,7 @@
   deepin-wallpapers, deepin-desktop-base, alsaLib, glib, gtk3,
   libgudev, libinput, libnl, librsvg, linux-pam, networkmanager,
   pulseaudio, xorg, python3Packages, hicolor-icon-theme, glibc,
-  tzdata, go, deepin, makeWrapper }:
+  tzdata, go, deepin, makeWrapper, wrapGAppsHook }:
 
 buildGoPackage rec {
   name = "${pname}-${version}";
@@ -45,6 +45,7 @@ buildGoPackage rec {
     python3Packages.python
     makeWrapper
     deepin.setupHook
+    wrapGAppsHook
   ];
 
   buildInputs = [
@@ -94,11 +95,15 @@ buildGoPackage rec {
   installPhase = ''
     make install PREFIX="$out" -C go/src/${goPackagePath}
     remove-references-to -t ${go} $out/lib/deepin-daemon/*
-    wrapProgram $out/lib/deepin-daemon/dde-session-daemon \
-      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
     searchHardCodedPaths $out
   '';
 
+  postFixup = ''
+    for binary in $out/lib/deepin-daemon/*; do
+      wrapProgram $binary "''${gappsWrapperArgs[@]}"
+    done
+  '';
+
   passthru.updateScript = deepin.updateScript { inherit name; };
 
   meta = with stdenv.lib; {
```

Note that it has to be done in `postFixup`.
