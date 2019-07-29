From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-qt5 fails to build on unstable
Date: Mon, 29 Jul 2019 14:15:25 +0000
Message-ID: <65547.c516009892@nixpkgs.nixlore.dev>
In-Reply-To: <65547@nixpkgs.nixlore.dev>
References: <65547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65547#issuecomment-516009892
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep I've seen that as well. Seems like some packages set
```
  preConfigure = ''
    qmakeFlags+=" PLUGINDIR=$out/$qtPluginPrefix"
  '';

```
to work around this but haven't had the time to test it yet.

EDIT: that fixed the first problem but not the second one:
```

 100] teto@jedha> nix build libsForQt5.fcitx-qt5  -f ~/nixpkgs                                                                      ~
note: keeping build directory '/tmp/nix-build-fcitx-qt5-1.2.3.drv-6'
builder for '/nix/store/sf7y3904nm2x8lhwaay980xpdwwk38w1-fcitx-qt5-1.2.3.drv' failed with exit code 2; last 10 log lines:
  -- Installing: /nix/store/cflpcsjj3mckijlabdn79qr6kx2p0prm-fcitx-qt5-1.2.3/lib/fcitx/libexec/fcitx-qt5-gui-wrapper
  CMake Error at quickphrase-editor/cmake_install.cmake:55 (file):
    file cannot create directory:
    /nix/store/hgj5kn0spn6az89w6asahv0a73zk256y-fcitx-4.2.9.6/lib/fcitx/qt.
    Maybe need administrative privileges.
  Call Stack (most recent call first):
    cmake_install.cmake:45 (include)
  
  
  make: *** [Makefile:106: install] Error 1
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/sf7y3904nm2x8lhwaay980xpdwwk38w1-fcitx-qt5-1.2.3.drv' failed

```
