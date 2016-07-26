From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt55.fcitx-qt5 don't build qt5 plugin folder
Date: Tue, 26 Jul 2016 01:20:25 +0000
Message-ID: <17252.c235135327@nixpkgs.nixlore.dev>
In-Reply-To: <17252@nixpkgs.nixlore.dev>
References: <17252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17252#issuecomment-235135327
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update: `CMAKE_INSTALL_QTPLUGINDIR` is just `QT_INSTALL_PLUGINS`.

Running `qt55.fcitx-qt5` and `qt56.fcitx-qt5` manually side by side show that `QT_INSTALL_PLUGINS` (`qmake -query QT_INSTALL_PLUGINS`) changes from `/nix/store/...` to `/run/user/1000/...` for both after the `configurePhase`.

Could `QT_INSTALL_PLUGINS` changes before `cmake_install.cmake` is generated in `qt55` case and thus result in a wrong path?
