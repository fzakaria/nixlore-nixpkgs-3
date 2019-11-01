From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth-editor: use qt's mkDerivation
Date: Fri, 01 Nov 2019 18:58:18 +0000
Message-ID: <72465.c548910931@nixpkgs.nixlore.dev>
In-Reply-To: <72465@nixpkgs.nixlore.dev>
References: <72465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72465#issuecomment-548910931
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This program is already wrapped, so wrapQtAppsHook will ignore wrapping it. This is because it ignores scripts.
> 
> It does seem to work anyway, but wrapping a program twice probably isn't great.
> Fixed, if it looks good I'll make a backport PR.

This was the content of the wrapper without using `wrapQtApp`
```
#! /nix/store/zavn4np1jvm79f0rafkv0p1mrag09qkz-bash-4.4-p23/bin/bash -e
export PYTHONPATH='/nix/store/f5fz7wa9nixd7qpzh6a1rp1ij7bxw0xq-vapoursynth-R47.2/lib/python3.7/site-packages'${PYTHONPATH:+':'}$PYTHONPATH
export LD_LIBRARY_PATH='/nix/store/f5fz7wa9nixd7qpzh6a1rp1ij7bxw0xq-vapoursynth-R47.2/lib'${LD_LIBRARY_PATH:+':'}$LD_LIBRARY_PATH
exec -a "$0" "/nix/store/mbbql8hkf5b8kplkji3h469wf5b6avk6-vapoursynth-editor-R19/bin/.vsedit-wrapped"  "$@"
```

so it was actually broken. 

Here's the content of the wrapper in the latest commit
```
#! /nix/store/zavn4np1jvm79f0rafkv0p1mrag09qkz-bash-4.4-p23/bin/bash -e
export QT_PLUGIN_PATH='/nix/store/js39qrk4i5i5my3nl317dniqk4sp5dgi-qtbase-5.12.5-bin/lib/qt-5.12.5/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/x507783mf613yhaksqcj2bpy14mrwa8l-qtsvg-5.12.5-bin/lib/qt-5.12.5/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/phka1gjvm55kmw7jw9nmm7aa62q7anlf-qtdeclarative-5.12.5-bin/lib/qt-5.12.5/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/phka1gjvm55kmw7jw9nmm7aa62q7anlf-qtdeclarative-5.12.5-bin/lib/qt-5.12.5/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QML2_IMPORT_PATH='/nix/store/cl4r46fmcihpig1slcpmm1s2bx72cv5h-qtquickcontrols-5.12.5/lib/qt-5.12.5/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/ays1cry94qjil280jjh9j283f2pkb74j-qtwayland-5.12.5-bin/lib/qt-5.12.5/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/ays1cry94qjil280jjh9j283f2pkb74j-qtwayland-5.12.5-bin/lib/qt-5.12.5/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QML2_IMPORT_PATH='/nix/store/kq988pbxyp5pwz54k51xdg54ljlva5w2-qtwebsockets-5.12.5-bin/lib/qt-5.12.5/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export PYTHONPATH='/nix/store/f5fz7wa9nixd7qpzh6a1rp1ij7bxw0xq-vapoursynth-R47.2/lib/python3.7/site-packages'${PYTHONPATH:+':'}$PYTHONPATH
export LD_LIBRARY_PATH='/nix/store/f5fz7wa9nixd7qpzh6a1rp1ij7bxw0xq-vapoursynth-R47.2/lib'${LD_LIBRARY_PATH:+':'}$LD_LIBRARY_PATH
exec -a "$0" "/nix/store/819qdp87gc22j989vqyn8kqmwrl2q5nv-vapoursynth-editor-R19/bin/.vsedit-wrapped"  "$@"
```

LGTM :+1: I can perform the backport manually for you as well.
