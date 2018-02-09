From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffpdf: move to using qt5
Date: Fri, 09 Feb 2018 16:37:10 +0000
Message-ID: <34676.c364486297@nixpkgs.nixlore.dev>
In-Reply-To: <34676@nixpkgs.nixlore.dev>
References: <34676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34676#issuecomment-364486297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34676&attempt_id=5bdfe3a6-402a-42cd-ade3-393835cf1038)

Partial log (click to expand)
```
/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash: name: command not found
make: [Makefile:411: qrc_resources.cpp] Error 127 (ignored)
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_CORE_LIB -I. -isystem /nix/store/jmrgichdf8b5xqhh5zksjix4q1ahzsrb-poppler-qt5-0.56.0-dev/include/poppler/cpp -isystem /nix/store/jmrgichdf8b5xqhh5zksjix4q1ahzsrb-poppler-qt5-0.56.0-dev/include/poppler/qt5 -isystem /nix/store/sazbcxgfvnw5xdvf792lq3jj0q9z5cki-qtbase-5.10.0-dev/include/QtPrintSupport -isystem /nix/store/sazbcxgfvnw5xdvf792lq3jj0q9z5cki-qtbase-5.10.0-dev/include/QtWidgets -isystem /nix/store/sazbcxgfvnw5xdvf792lq3jj0q9z5cki-qtbase-5.10.0-dev/include/QtGui -isystem /nix/store/sazbcxgfvnw5xdvf792lq3jj0q9z5cki-qtbase-5.10.0-dev/include/QtCore -I. -isystem /nix/store/il5lznq1dqzwsr3mjlhxd38iqdgwrf0g-mesa-noglu-17.3.3-dev/include -I/nix/store/sazbcxgfvnw5xdvf792lq3jj0q9z5cki-qtbase-5.10.0-dev/mkspecs/linux-g++ -o qrc_resources.o qrc_resources.cpp
g++: error: qrc_resources.cpp: No such file or directory
g++: fatal error: no input files
compilation terminated.
make: *** [Makefile:518: qrc_resources.o] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/3qlix4amm1i9yzc7q4xrrxa6jj3gv674-diffpdf-2.1.3.drv' failed with exit code 2
error: build of '/nix/store/3qlix4amm1i9yzc7q4xrrxa6jj3gv674-diffpdf-2.1.3.drv' failed
```
