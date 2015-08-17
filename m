From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When using Qt Creator: cannot find -lGL
Date: Mon, 17 Aug 2015 18:00:50 +0000
Message-ID: <9300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9300
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating and building a default "Qt Widgets Application" results in

```
...(compile output window)
g++ -Wl,-rpath,/nix/store/1w7h7p6s2srfw2ady90k7072991lrnpp-qtbase-5.4.2/lib -o qt-test3 main.o mainwindow.o moc_mainwindow.o   -L/nix/store/1w7h7p6s2srfw2ady90k7072991lrnpp-qtbase-5.4.2/lib -lQt5Widgets -lQt5Gui -lQt5Core -lGL -lpthread 
/nix/store/b8qhjrwf8sf9ggkjxqqav7f1m6w83bh0-binutils-2.23.1/bin/ld: cannot find -lGL
collect2: error: ld returned 1 exit status
```

One solution is to manually add `LIBS += -L/run/opengl-driver/lib` to the .pro file. But is it possible to do something with qtcreator / qt so that we don't have to do this manual step?

If I'm not mistaken, I think we want qtcreator to try linking with mesa (not `/run/opengl-driver/lib`, which is NixOS specific) and then have the built program pick a possibly different openGL provider at runtime.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9300
