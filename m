From: "nezumi1503" <nezumi1503@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-qt5 fails to build on unstable
Date: Wed, 31 Jul 2019 14:08:44 +0000
Message-ID: <65547.c516864987@nixpkgs.nixlore.dev>
In-Reply-To: <65547@nixpkgs.nixlore.dev>
References: <65547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65547#issuecomment-516864987
X-GitHub-Login: nezumi1503
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue on stable

`-- Installing: /nix/store/phkl5sfpn4jvncjd2sa29g182gpmmja7-fcitx-qt5-1.2.3/share/locale/zh_CN/LC_MESSAGES/fcitx-qt5.mo
-- Installing: /nix/store/phkl5sfpn4jvncjd2sa29g182gpmmja7-fcitx-qt5-1.2.3/share/locale/zh_TW/LC_MESSAGES/fcitx-qt5.mo
-- Installing: /nix/store/g83143pyn6sc1x1nqqjcamap4c2b1rbw-qtbase-5.12.0-bin/lib/qt-5.12/plugins/platforminputcontexts/libfcitxplatforminputcontextplugin.so
CMake Error at platforminputcontext/cmake_install.cmake:55 (file):
  file INSTALL cannot copy file
  "/build/source/build/platforminputcontext/libfcitxplatforminputcontextplugin.so"
  to
  "/nix/store/g83143pyn6sc1x1nqqjcamap4c2b1rbw-qtbase-5.12.0-bin/lib/qt-5.12/plugins/platforminputcontexts/libfcitxplatforminputcontextplugin.so".
Call Stack (most recent call first):
  cmake_install.cmake:47 (include)


make: *** [Makefile:106: install] Error 1
builder for '/nix/store/ypfmrmajq452nmskg0ffwa27hm58l492-fcitx-qt5-1.2.3.drv' failed with exit code 2
cannot build derivation '/nix/store/hdsvn6hc7h7wf29kdnpvr7iaivplyyb8-fcitx-with-plugins-4.2.9.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4lwxfbacn5fcymlm3jpv6wl4anllxmzd-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d4k8dywj47xrbxfmvdaw4gywnwdn874r-xsession-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fj8xinm3fjd7sp9s20iqg23yx27zc193-nixos-system-voyagertwo-19.09pre186857.239fffc90d7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fj8xinm3fjd7sp9s20iqg23yx27zc193-nixos-system-voyagertwo-19.09pre186857.239fffc90d7.drv' failed
`

Note that I have a following setting in configuration.nix:

`environment.extraOutputsToInstall = ["out"];
  environment.pathsToLink = [ "/share/locale" ];`
