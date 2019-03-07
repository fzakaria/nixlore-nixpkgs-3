From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] datovka, libisds: init at 4.12.0 and 0.10.8; added maintainer cptMikky
Date: Thu, 07 Mar 2019 17:07:33 +0000
Message-ID: <57031.c470610731@nixpkgs.nixlore.dev>
In-Reply-To: <57031@nixpkgs.nixlore.dev>
References: <57031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57031#issuecomment-470610731
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a preview, Datovka doesn't build.
```
g++ -c -g -O0 -std=c++11 -Wall -Wextra -pedantic -Wdate-time -Wformat -Werror=format-security -O2 -Wall -W -D_REENTRANT -fPIC -DDEBUG=1 -DVERSION=\"4.12.0\" -DDATADIR=\"/nix/store/7gc3dryzi5xw41b42gvi5sp9d8285ndz-datovka-4.12.0/share\" -DPKGDATADIR=\"\" -DLOCALE_INST_DIR="\"/nix/store/7gc3dryzi5xw41b42gvi5sp9d8285ndz-datovka-4.12.0/share/datovka/localisations\"" -DTEXT_FILES_INST_DIR="\"/nix/store/7gc3dryzi5xw41b42gvi5sp9d8285ndz-datovka-4.12.0/share/doc/datovka\"" -DQT_NO_DEBUG -DQT_SVG_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_SQL_LIB -DQT_CORE_LIB -I. -I/usr/include/libxml2 -isystem /nix/store/ywqn919y4lnmfy2dpk5zx1bd6pkkv9dg-qtsvg-5.12.0-dev/include/QtSvg -isystem /nix/store/9ghnbhx3qwdawci3p24yc4axxblwjhbw-qtbase-5.12.0-dev/include/QtPrintSupport -isystem /nix/store/9ghnbhx3qwdawci3p24yc4axxblwjhbw-qtbase-5.12.0-dev/include/QtWidgets -isystem /nix/store/9ghnbhx3qwdawci3p24yc4axxblwjhbw-qtbase-5.12.0-dev/include/QtGui -isystem /nix/store/9ghnbhx3qwdawci3p24yc4axxblwjhbw-qtbase-5.12.0-dev/include/QtNetwork -isystem /nix/store/9ghnbhx3qwdawci3p24yc4axxblwjhbw-qtbase-5.12.0-dev/include/QtSql -isystem /nix/store/9ghnbhx3qwdawci3p24yc4axxblwjhbw-qtbase-5.12.0-dev/include/QtCore -Igen_moc -I/nix/store/vl9ma114n5xh3q7p9vjhl1p7vzg3vp1r-mesa-noglu-18.3.4-dev/include -Igen_ui -I/nix/store/9ghnbhx3qwdawci3p24yc4axxblwjhbw-qtbase-5.12.0-dev/mkspecs/linux-g++ -o gen_objects/src/cli/cli_parser.o src/cli/cli_parser.cpp
In file included from src/about.cpp:32:0:
/nix/store/cvx6vfnl6wc89l5cigvz3rlvh85rbb90-libisds-0.10.8/include/isds.h:10:10: fatal error: libxml/tree.h: No such file or directory
 #include <libxml/tree.h>    /* For xmlDoc and xmlNodePtr */
          ^~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:2225: gen_objects/src/about.o] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/gkvm2g4hv9svvi901va7gvhins2r2p88-datovka-4.12.0.drv' failed with exit code 2

```
