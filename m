From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FOSS music trackers packaging effort
Date: Sat, 17 Apr 2021 21:04:22 +0000
Message-ID: <81815.c821887369@nixpkgs.nixlore.dev>
In-Reply-To: <81815@nixpkgs.nixlore.dev>
References: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815#issuecomment-821887369
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `exotracker` {- [H](https://gitlab.com/exotracker/exotracker-cpp) -}

---

> - [x] hivelytracker {R H #95797}
>   - [ ] unbreak darwin (relevant comments in the init pr)

I remembered this was still open. I hacked together a Darwin build, derivation needs cleanup & some more `lib.optional*` usage to not break Linux building. Has some problems like missing graphics on my end that may be a problem with my system, or with the packaging. But at least it builds & doesn't crash, so it's an improvement I guess? :sweat_smile:.

![Screenshot_macOS_2021-04-17_22:32:20](https://user-images.githubusercontent.com/23431373/115126076-d9bb2f00-9fcc-11eb-9746-273a425c5a7a.png)

Don't have the time rn to flip between machines and fix everything up, but I'll review a PR if you clean it up & CC me.

  Clickme for patch
```patch
@@ -3,6 +3,7
 , fetchFromGitHub
 , pkg-config
 , makeWrapper
+, xcbuildHook
 , SDL
 , SDL_image
 , SDL_ttf
@@ -24,34 +25,63 stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     makeWrapper
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin xcbuildHook;
 
   buildInputs = [
     SDL
     SDL_image
     SDL_ttf
-    gtk2
-    glib
+    # gtk2
+    # glib
   ];
 
-  makeFlags = [
-    "-C sdl"
-    "-f Makefile.linux"
-    PREFIX=$(out)"
-  ];
+  # makeFlags = [
+  #   "-C sdl"
+  #   "-f Makefile.linux"
+  #   PREFIX=$(out)"
+  # ];
 
   # TODO: try to exclude gtk and glib from darwin builds
   NIX_CFLAGS_COMPILE = [
-    "-I${SDL}/include/SDL"
+    "-I${SDL.dev}/include/SDL"
     "-I${SDL_image}/include/SDL"
     "-I${SDL_ttf}/include/SDL"
-    "-I${gtk2.dev}/include/gtk-2.0"
-    "-I${glib.dev}/include/glib-2.0"
+    # "-I${gtk2.dev}/include/gtk-2.0"
+    # "-I${glib.dev}/include/glib-2.0"
   ];
 
+  preBuild = ''
+    cd sdl/osx/xcode
+    # xcode project expects SDL Frameworks for linking, we only have dylibs
+    substituteInPlace Hivelytracker.xcodeproj/project.pbxproj \
+      --replace 'lastKnownFileType = wrapper.framework; name = SDL.framework; path = /Library/Frameworks/SDL.framework' 'lastKnownFileType = "compiled.mach-o.dylib"; name = libSDL.dylib; path = ${SDL}/lib/libSDL.dylib' \
+      --replace 'lastKnownFileType = wrapper.framework; name = SDL_image.framework; path = /Library/Frameworks/SDL_image.framework' 'lastKnownFileType = "compiled.mach-o.dylib"; name = libSDL_image.dylib; path = ${SDL_image}/lib/libSDL_image.dylib' \
+      --replace 'lastKnownFileType = wrapper.framework; name = SDL_ttf.framework; path = /Library/Frameworks/SDL_ttf.framework' 'lastKnownFileType = "compiled.mach-o.dylib"; name = libSDL_ttf.dylib; path = ${SDL_ttf}/lib/libSDL_ttf.dylib'
+    substituteInPlace ../../../hvl2wav/Makefile \
+      --replace 'gcc' '${stdenv.cc.targetPrefix}cc'
+  '';
+
   # Also build the hvl2wav tool
   postBuild = ''
-    make -C hvl2wav
+    make -C ../../../hvl2wav
+  '';
+
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    runHook preInstall
+    install -Dm755 Products/Release/Hivelytracker.app/Contents/MacOS/Hivelytracker $out/lib/Hivelytracker
+    cp -R Products/Release/Hivelytracker.app/Contents/Resources/* $out/lib/hivelytracker
+    # Crashes if fonts are not in ttf/ subdirectory
+    mkdir $out/lib/hivelytracker/ttf
+    mv $out/lib/hivelytracker/{*.,}ttf
+    mkdir $out/bin
+    runHook postInstall
   '';
 
   postInstall = ''
@@ -59,11 +89,11 @@ stdenv.mkDerivation rec {
     # Ideally we should patch the sources, but the program can't open
     # files passed as arguments anyway, so this works well enough until the
     # issue is fixed.
-    wrapProgram $out/bin/hivelytracker \
-      --run "cd $out/share/hivelytracker"
+    makeWrapper $out/lib/hivelytracker/Hivelytracker $out/bin/hivelytracker \
+      --run "cd $out/lib/hivelytracker"
 
     # Also install the hvl2wav tool
-    install -Dm755 hvl2wav/hvl2wav $out/bin/hvl2wav
+    install -Dm755 ../../../hvl2wav/hvl2wav $out/bin/hvl2wav
   '';
 
   meta = with lib; {
@@ -83,7 +113,6 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     platforms = platforms.all;
     maintainers = with maintainers; [ fgaz ];
-    broken = stdenv.isDarwin; # TODO: try to use xcbuild
   };
 }
```
---

> > FT and any fork thereof is Windows-only
>
> oops, I thought I filtered out all of those, thanks

Actually, [nesicide](https://github.com/christopherpow/nesicide) includes a version of FamiTracker that's cross-platform, via an MFC-over-Qt compatibility layer. It [has](https://github.com/christopherpow/nesicide/issues/75#issuecomment-812541476) [some](https://github.com/christopherpow/nesicide/issues/74) [problems](https://github.com/christopherpow/nesicide/issues/73) but it can launch and produce some sound. I haven't tried packaging the whole IDE yet though.

![grafik](https://user-images.githubusercontent.com/23431373/115126353-bee9ba00-9fce-11eb-8a21-43ae43b016e2.png)
