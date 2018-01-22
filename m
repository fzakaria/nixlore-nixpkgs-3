From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: clean up and fix on Darwin
Date: Mon, 22 Jan 2018 00:04:02 +0000
Message-ID: <34120.r90350474@nixpkgs.nixlore.dev>
In-Reply-To: <34120@nixpkgs.nixlore.dev>
References: <34120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34120#pullrequestreview-90350474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin
```
clang++ -std=c++11 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR=\"/nix/store/by2nxmg543s81s9ffq55p2zmwf4r3hay-newsboat-2.10.2/share/locale\" -I/nix/store/g7v6lzy4kw1c7xiak8n49xs3y7v67v6n-sqlite-3.21.0-dev/include -I/nix/store/sv4anzzzy208msiz8vqqkaln7khf01jc-curl-7.57.0-dev/include -I/nix/store/hqjk6s39s6vpkfjmmq1spcg67hcvgwm9-libxml2-2.9.7-dev/include/libxml2 -I/include -I/nix/store/wy6ymh7rr9r87qjvxzi3s79gip72s8lk-json-c-0.12.1-dev/include/json-c -D_DARWIN_C_SOURCE -I/nix/store/jp2f4v52cw36xwdjlp8s23i29a3xfbp6-ncurses-6.0-20171125-dev/include/ncursesw -I/nix/store/jp2f4v52cw36xwdjlp8s23i29a3xfbp6-ncurses-6.0-20171125-dev/include -o src/logger.o -c src/logger.cpp
clang++ -std=c++11 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR=\"/nix/store/by2nxmg543s81s9ffq55p2zmwf4r3hay-newsboat-2.10.2/share/locale\" -I/nix/store/g7v6lzy4kw1c7xiak8n49xs3y7v67v6n-sqlite-3.21.0-dev/include -I/nix/store/sv4anzzzy208msiz8vqqkaln7khf01jc-curl-7.57.0-dev/include -I/nix/store/hqjk6s39s6vpkfjmmq1spcg67hcvgwm9-libxml2-2.9.7-dev/include/libxml2 -I/include -I/nix/store/wy6ymh7rr9r87qjvxzi3s79gip72s8lk-json-c-0.12.1-dev/include/json-c -D_DARWIN_C_SOURCE -I/nix/store/jp2f4v52cw36xwdjlp8s23i29a3xfbp6-ncurses-6.0-20171125-dev/include/ncursesw -I/nix/store/jp2f4v52cw36xwdjlp8s23i29a3xfbp6-ncurses-6.0-20171125-dev/include -o src/exception.o -c src/exception.cpp
clang++ -std=c++11 -ggdb -Iinclude -Istfl -Ifilter -I. -Irss -Werror -Wall -Wextra -Wunreachable-code -DLOCALEDIR=\"/nix/store/by2nxmg543s81s9ffq55p2zmwf4r3hay-newsboat-2.10.2/share/locale\" -I/nix/store/g7v6lzy4kw1c7xiak8n49xs3y7v67v6n-sqlite-3.21.0-dev/include -I/nix/store/sv4anzzzy208msiz8vqqkaln7khf01jc-curl-7.57.0-dev/include -I/nix/store/hqjk6s39s6vpkfjmmq1spcg67hcvgwm9-libxml2-2.9.7-dev/include/libxml2 -I/include -I/nix/store/wy6ymh7rr9r87qjvxzi3s79gip72s8lk-json-c-0.12.1-dev/include/json-c -D_DARWIN_C_SOURCE -I/nix/store/jp2f4v52cw36xwdjlp8s23i29a3xfbp6-ncurses-6.0-20171125-dev/include/ncursesw -I/nix/store/jp2f4v52cw36xwdjlp8s23i29a3xfbp6-ncurses-6.0-20171125-dev/include -o src/utils.o -c src/utils.cpp
src/utils.cpp:9:10: fatal error: 'iconv.h' file not found
#include <iconv.h>
         ^~~~~~~~~
1 error generated.
make: *** [Makefile:113: src/utils.o] Error 1
builder for '/nix/store/mal2pxvvmz58dfv58kyfm43v4i8lqinq-newsboat-2.10.2.drv' failed with exit code 2
error: build of '/nix/store/mal2pxvvmz58dfv58kyfm43v4i8lqinq-newsboat-2.10.2.drv' failed
```
