From: "shatsky" <shatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma Wayland
Date: Tue, 28 Apr 2020 14:22:20 +0000
Message-ID: <43757.c620639079@nixpkgs.nixlore.dev>
In-Reply-To: <43757@nixpkgs.nixlore.dev>
References: <43757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43757#issuecomment-620639079
X-GitHub-Login: shatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, the problem is that hardware acceleration is not working in kwin_wayland if it's launched with drm backend (i. e. from tty). I've tracked this to kwin compositing plugin selection mechanism ("SceneOpenGL" compositing plugin is responsible for initializing EGL, calling the code in mesa which actually adds wayland globals to compositor registry allowing clients to create hardware accelerated rendering contexts). For x11 backend, kwin_wayland instantiates "SceneOpenGL"; however, when run with drm backend, it instantiates "SceneQPainter" backend, which doesn't initialize EGL at all. Relevant code is in composite.cpp, `Compositor::setupStart()`. What I've already checked:
- KWinSceneOpenGL.so path (/nix/store/${kwin-output-bin}/lib/qt-5.12.7/plugins/org.kde.kwin.scenes/KWinSceneOpenGL.so) is among paths searched by `KPluginLoader::findPlugins()` (it is logged with `env QT_LOGGING_RULES="*.debug=true"` ; anyway, KWinSceneQPainter.so is in the same dir and wouldn't load otherwise)
- HAVE_GBM which is required for "SceneOpenGL" selection and EGL initialization on drm platform is not set during build of `pkgs.kwin` because of missing mesa dependency, but I've added overridden kwin to pkgs like
```
    kwin_with_gbm = pkgs.plasma5.kwin.overrideAttrs (oldAttrs: rec { 
      buildInputs = oldAttrs.buildInputs ++ [ pkgs.mesa ];
    });
```
and assured that libgbm is reported by cmake during build
`-- Found gbm: /nix/store/8y2nakqqmqncp35w8ifdx4gc9b7lrzfn-mesa-19.3.3/lib/libgbm.so (found version "19.3.3") `
and listed by ldd for `lib/qt-5.12.7/plugins/org.kde.kwin.waylandbackends/KWinWaylandDrmBackend.so` ; however, when I run this kwin_wayland binary which I identified like
```
nix-repl> :l <nixpkgs/nixos>         
Added 6 variables.

nix-repl> pkgs.kwin_with_gbm.outPath
"/nix/store/44ranqmbhxyc3wj46h4kjnv7xry1xxkz-kwin-5.17.5-bin"
```
, "SceneQPainter" is still instantiated instead of "SceneOpenGL".

UPDATE it is really because of missing mesa/libgbm dependency. kwin_wayland built with it provides hardware acceleration. However, if it is built as overridden pkg with its own attr name in Nix scope (`kwin_with_gbm` in my example), it still tries to pick kwin drm platform plugin of kwin built as `plasma5.kwin` which are available in `/run/current-system/sw/lib/qt-5.12.7/plugins/`. I couldn't override it with `env QT_PLUGIN_PATH` nor with qt.conf in directory which kwin_wayland binary is placed in and launched from. I ensured this path is nowhere in env but it still picks it. Finally, I've unset PATH (which has `/run/current-system/sw/bin` along with other paths which can be matched to `../lib` paths somewhy appearing in actual Qt plugins search paths) and this did it. Now, there are 2 problems:
- I can't override plasma5.kwin (tried `plasma5.overrideScope'` but resulting `plasma5` is somewhy missing `override` attr which is used somewhere else)
- Qt unconditionally adding plugin search paths based on PATH is anyway bad, I think something should be done about it; I've already seen Qt software failing on Nix and I think now it was because of this, e. g. when Qt app installed into user env tried to pick runtime-uncompatible plugin from system-wide dir
