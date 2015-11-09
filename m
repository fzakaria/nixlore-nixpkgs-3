From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Backport Qt 5.5 improvements to release-15.09
Date: Mon, 09 Nov 2015 16:59:18 +0000
Message-ID: <10918.c155123460@nixpkgs.nixlore.dev>
In-Reply-To: <10918@nixpkgs.nixlore.dev>
References: <10918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10918#issuecomment-155123460
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtcreator wrapper on master:

```
$ cat ./result/bin/qtcreator
#! /nix/store/xag5ayq906w9zhlxs8wayv4kvpiyqphq-bash-4.3-p42/bin/bash -e
export QT_PLUGIN_PATH=/nix/store/msack3cmh2p7kf5bcp26cqkwaky7rlyx-qtbase-5.4.2/lib/qt5/plugins:/nix/store/8bx376rlb148x6r3l2d4khmmfidblwh8-qttools-5.4.2/lib/qt5/plugins:/nix/store/87a2w6l3zzq1639fvsqzpxhpafpkvdrf-qtdeclarative-5.4.2/lib/qt5/plugins:/nix/store/k5r82x2xkqszjmqkq56zzgdi7n1scchm-qtsvg-5.4.2/lib/qt5/plugins:/nix/store/2wx1xyd3c8diwxv0j8xkzi6hz52qsg34-qtwebkit-5.4.2/lib/qt5/plugins:/nix/store/4zmw4j52c12c687m26gc9q524imwbw1d-qtlocation-5.4.2/lib/qt5/plugins:/nix/store/0anpmz654yfsaz5ygjv8x4xp3ghkd2rs-qtmultimedia-5.4.2/lib/qt5/plugins:/nix/store/xzbza4qh0f8adlsf955896bkv2spyk2b-qtsensors-5.4.2/lib/qt5/plugins${QT_PLUGIN_PATH:+:}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH=/nix/store/87a2w6l3zzq1639fvsqzpxhpafpkvdrf-qtdeclarative-5.4.2/lib/qt5/qml:/nix/store/2wx1xyd3c8diwxv0j8xkzi6hz52qsg34-qtwebkit-5.4.2/lib/qt5/qml:/nix/store/4zmw4j52c12c687m26gc9q524imwbw1d-qtlocation-5.4.2/lib/qt5/qml:/nix/store/0anpmz654yfsaz5ygjv8x4xp3ghkd2rs-qtmultimedia-5.4.2/lib/qt5/qml:/nix/store/xzbza4qh0f8adlsf955896bkv2spyk2b-qtsensors-5.4.2/lib/qt5/qml:/nix/store/g18b9lxwr023m2l0iq2a1l89c9c0z184-qtquickcontrols-5.4.2/lib/qt5/qml${QML2_IMPORT_PATH:+:}$QML2_IMPORT_PATH
exec -a "$0" /nix/store/k65jp38x3v6k1cxxmwil9s717mgynd9i-qtcreator-3.4.2/bin/.qtcreator-wrapped "${extraFlagsArray[@]}" "$@"
```

qtcreator on master + build with qt55 (see patch in previous post):

```
$ cat ./result/bin/qtcreator
#! /nix/store/xag5ayq906w9zhlxs8wayv4kvpiyqphq-bash-4.3-p42/bin/bash -e
export QML2_IMPORT_PATH=/nix/store/8nzfzjd1ihkv7djl9wyasj96gzjr7mrb-qtquickcontrols-5.5.0/lib/qt5/qml${QML2_IMPORT_PATH:+:}$QML2_IMPORT_PATH
exec -a "$0" /nix/store/zmpf6ydrjdydd85wh6splpywv6aj4782-qtcreator-3.4.2/bin/.qtcreator-wrapped "${extraFlagsArray[@]}" "$@"
```
