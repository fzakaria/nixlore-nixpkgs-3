From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QtCreator crashes if running in an environment with different Qt version
Date: Fri, 06 Nov 2015 16:20:17 +0000
Message-ID: <10847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10847
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was under the impression that the Qt library version used to build QtCreator was completely independent of what Qt toolkit version is being used for application development _within_ the IDE. (I think I've seen tutorials where QtCreator has been configured with more than one Qt toolkit, ready for use in application development.)

But when I update the Qt toolkit from the default 5.4, which is the same version as QtCreator is built with, to 5.5, then QtCreator will not start:

``` shell
chrootenv:bfo@mini:~/workdir$ qtcreator
/usr/bin/qtcreator: symbol lookup error: /nix/store/3v30d8v5sjx8wf1v5pxpqj72pcda8xqq-qtquickcontrols-5.4.2/lib/qt5/qml/QtQuick/Layouts/libqquicklayoutsplugin.so: undefined symbol: _ZN17QGridLayoutEngineC2E6QFlagsIN2Qt13AlignmentFlagEE
```

(This is inside a FHS user env.)

I re-tried after removing state files in $HOME (`rm -rf ~/.config/QtProject* ~/.config/TrollTech.conf`). Same result.

Is this a true bug?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10847
