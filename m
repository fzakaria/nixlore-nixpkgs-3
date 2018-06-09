From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: poppler-utils broken on Darwin
Date: Sat, 09 Jun 2018 18:31:34 +0000
Message-ID: <41765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41765
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is using today's `nixpkgs-unstable` channel, commit 41cdec2e513dbf78ab0fae5a493f0f8b1354ca5e:

```
builder for '/nix/store/q86lvqzx0jrbpcj7zq02k3jbw34gn2mw-poppler-utils-0.65.0.drv' failed with exit code 1; last 10 log lines:
  [152/219] Building CXX object utils/CMakeFiles/pdfsig.dir/parseargs.cc.o
  [153/219] Building CXX object utils/CMakeFiles/pdfsig.dir/Win32Console.cc.o
  [154/219] Building CXX object utils/CMakeFiles/pdfsig.dir/pdfsig.cc.o
  FAILED: utils/CMakeFiles/pdfsig.dir/pdfsig.cc.o
  /nix/store/1raxjnnz5fzjl216r6w9bffprqqxw3jr-clang-wrapper-5.0.2/bin/clang++  -DUSE_OPENJPEG2 -I../ -I../fofi -I../goo -I../poppler -I. -Ipoppler -I../utils -Iutils -I/nix/store/gb4nf14p0g0ji7rm0kphqldzjjmzkp9g-curl-7.60.0-dev/include -I/nix/store/hriac9k1bpdyx8rw0wyavma4s25qxvsc-fontconfig-2.12.6-dev/include -I/nix/store/wv3c17l8xzdf1rzzncgasgcyjzja8vj2-freetype-2.9-dev/include/freetype2 -I/nix/store/hdml2bqqxzcdsdggp90cmvzw7gl8rw4k-zlib-1.2.11-dev/include -I/nix/store/zqsg68lxvvhrd0n2b8xcnh8pz1d3m8pp-libjpeg-turbo-1.5.3-dev/include -I/nix/store/mjacrmpyb47j0m1z9dapr36ms485q9qf-libpng-apng-1.6.34-dev/include -I/nix/store/xayyn6z7sb1h6ddj55791bm208ga1wm5-libtiff-4.0.9-dev/include -I/nix/store/4b87by4j3w86jaj50j2d2g01dl3fawp6-openjpeg-2.3.0-dev/include/openjpeg-2.3 -I/nix/store/zrq459hasl8sgb3laqqq6drp2lk7hqhn-lcms2-2.9-dev/include -I/nix/store/pddpllkcxhip407b9452g8v74fc05kfk-cairo-1.15.12-dev/include/cairo -std=c++11 -O3 -DNDEBUG -arch x86_64   -I/nix/store/mg1xf8d6897myawvcj3fv3cfsw4fc457-nss-3.36.1-dev/include/nss -I/nix/store/mipxxlxf2q9sgaclnk1yxlv930v074vd-nspr-4.19-dev/include -MD -MT utils/CMakeFiles/pdfsig.dir/pdfsig.cc.o -MF utils/CMakeFiles/pdfsig.dir/pdfsig.cc.o.d -o utils/CMakeFiles/pdfsig.dir/pdfsig.cc.o -c ../utils/pdfsig.cc
  ../utils/pdfsig.cc:107:63: error: use of undeclared identifier 'basename'
      GooString *path = GooString::format(format->getCString(), basename(filename), sig_num);
                                                                ^
  1 error generated.
  ninja: build stopped: subcommand failed.
```

Pinging @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41765
