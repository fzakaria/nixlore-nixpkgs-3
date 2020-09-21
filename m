From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-rime: Init at 1.4.0
Date: Mon, 21 Sep 2020 07:23:48 +0000
Message-ID: <77877.rc491836081@nixpkgs.nixlore.dev>
In-Reply-To: <77877.rc368299237@nixpkgs.nixlore.dev>
References: <77877@nixpkgs.nixlore.dev> <77877.rc368299237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77877#discussion_r491836081
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  # FIXME: Replace brise (deprecated) with rime/plum
> +  buildInputs = [ pkgconfig cmake librime ibus libnotify brise ];
> +
> +  # cmake cannont automatically find our nonstandard brise install location
> +  cmakeFlags = [ "-DRIME_DATA_DIR=${brise}/share/rime-data" ];
> +
> +  # Copied from Makefile as cmake will override it
> +  installPhase = ''

Something like this might work better:

```patch
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
@@ -41,6 +41,10 @@ stdenv.mkDerivation rec {
     "-DRIME_DATA_DIR=${brise}/share/rime-data"
   ];
 
+  installFlags = [
+    "PREFIX=${placeholder ''out''}"
+  ];
+
   # Fix hard-coded paths references on rime-data and icons
   preBuild = ''
     sed -i ../rime_config.h -E \
@@ -48,17 +52,10 @@ stdenv.mkDerivation rec {
       -e "s|(IBUS_RIME_ICONS_DIR).+$|\1 \"$out/share/ibus-rime/icons\"|"
   '';
 
-  # CMake script does not provide install phrase
-  installPhase = ''
-    install -m 755 -d $out/share/ibus/component
-    install -m 644 -t $out/share/ibus/component/ ${src}/rime.xml
-
-    install -m 755 -d $out/lib/ibus-rime
-    install -m 755 -t $out/lib/ibus-rime/ ibus-engine-rime
-
-    install -m 755 -d $out/share/ibus-rime
-    install -m 755 -d $out/share/ibus-rime/icons
-    install -m 644 -t $out/share/ibus-rime/icons/ ${src}/icons/*.png
+  preInstall = ''
+    # CMake script does not provide install phrase,
+    # we need to use the Makefile in the source tree.
+    cd ..
   '';
 
   # The ibus config rime.xml hard-coded binary path for ibus-engine-rime
```

Of course, it would be best if the `install` target were added to `CMakeLists.txt`. I opened an issue about that: https://github.com/rime/ibus-rime/issues/108
