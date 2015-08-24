From: "akaWolf" <akaWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtcreator: refactor for using qt54; qt4SDK, qt5SDK: commented
Date: Mon, 24 Aug 2015 04:34:11 +0000
Message-ID: <9343.c134030316@nixpkgs.nixlore.dev>
In-Reply-To: <9343@nixpkgs.nixlore.dev>
References: <9343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9343#issuecomment-134030316
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel 

```
$ cat `which qtcreator`
#! /nix/store/zmd4jk4db5lgxb8l93mhkvr3x92g2sx2-bash-4.3-p39/bin/bash -e
export QT_PLUGIN_PATH=/nix/store/w523xdv73yrizaiscf9irkj5za3fkgs7-qtbase-5.4.2/lib/qt5/plugins:/nix/store/cm0p23p8sbrc0a0ba2zjcmmf3vwv64b9-qttools-5.4.2/lib/qt5/plugins:/nix/store/9qka6j1aq03mpy02xj5py10z2j5b0pk9-qtdeclarative-5.4.2/lib/qt5/plugins:/nix/store/8zz171fmapgaky9y85d22vij7h3jlvx7-qtsvg-5.4.2/lib/qt5/plugins:/nix/store/yl06byvlm4d1acha0bhp7fym2sizb37i-qtwebkit-5.4.2/lib/qt5/plugins:/nix/store/q1qr7wc6im6x9hprdpr4fw5z1ww1x77i-qtlocation-5.4.2/lib/qt5/plugins:/nix/store/d85jr7gsdx9qfmc3wixrxqj8hyfi8qrv-qtmultimedia-5.4.2/lib/qt5/plugins:/nix/store/6ghq1h8klylqvb2vl37710lvfklbj7cp-qtsensors-5.4.2/lib/qt5/plugins${QT_PLUGIN_PATH:+:}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH=/nix/store/9qka6j1aq03mpy02xj5py10z2j5b0pk9-qtdeclarative-5.4.2/lib/qt5/qml:/nix/store/yl06byvlm4d1acha0bhp7fym2sizb37i-qtwebkit-5.4.2/lib/qt5/qml:/nix/store/q1qr7wc6im6x9hprdpr4fw5z1ww1x77i-qtlocation-5.4.2/lib/qt5/qml:/nix/store/d85jr7gsdx9qfmc3wixrxqj8hyfi8qrv-qtmultimedia-5.4.2/lib/qt5/qml:/nix/store/6ghq1h8klylqvb2vl37710lvfklbj7cp-qtsensors-5.4.2/lib/qt5/qml${QML2_IMPORT_PATH:+:}$QML2_IMPORT_PATH
exec /nix/store/zvbhp70b1frknpdiljl5hdi4whagrw23-qtcreator-3.4.2/bin/.qtcreator-wrapped "${extraFlagsArray[@]}" "$@"
```

where is Qt Declarative for QML2_IMPORT_PATH?
maybe something else is missing.

Update: Hmmm... Qt Declarative is here. Ah, yeah, lack of Quick Controls.

Update 2: Ah, I see, I need to specify it at buildInputs. But that module isn't needed for build, just at runtime. Can/should we separate build- and run-time dependencies?

Update 3: Add to buildInputs of Quick Controls didn't help. Why there is also qttools, qtsvg, qtwebkit (!!!), qtlocation, qtmultimedia, qtsensors? We need only qtbase + qtscript + qtdeclarative for build and qtdeclarative + qtquickcontrols for runtime. Something is definitely broken.
There are two ways: or we are set all qt submodules into env vars, or we set only that submodules, which we are setting in .nix file (for example, in buildInputs).
Current situation does not fit into any of above ways.

Uptade 4: Anyway, we need there only those modules, which we are set in the .nix of package.
The question is only: Should we split runtime and buildtime dependencies?
